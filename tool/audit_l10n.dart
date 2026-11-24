// Run with: dart run tool/audit_l10n.dart [--write-baseline]
// Reviews literal UI arguments. Religious source text, proper names and
// technical identifiers are reviewed explicitly in l10n_literal_allowlist.json.
import 'dart:convert';
import 'dart:io';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';

const _allowlistPath = 'tool/l10n_literal_allowlist.json';

void main(List<String> args) {
  final found = <String, Map<String, Object>>{};
  for (final file in Directory(
    'lib',
  ).listSync(recursive: true).whereType<File>()) {
    if (!file.path.endsWith('.dart') ||
        file.path.endsWith('.g.dart') ||
        file.path.startsWith('lib/l10n/'))
      continue;
    final parsed = parseString(
      content: file.readAsStringSync(),
      throwIfDiagnostics: false,
    );
    parsed.unit.accept(
      _UiLiterals((literal) {
        final source = literal.text;
        if (!RegExp(r'[a-zA-Z\u0600-\u06ff]{2}').hasMatch(source)) return;
        final key = '${file.path}::$source';
        found[key] = {
          'file': file.path,
          'line': parsed.lineInfo.getLocation(literal.offset).lineNumber,
          'text': source,
        };
      }),
    );
  }
  if (args.contains('--write-baseline')) {
    File(_allowlistPath).writeAsStringSync(
      '${const JsonEncoder.withIndent('  ').convert({for (final k in found.keys) k: 'REVIEW REQUIRED'})}\n',
    );
    stdout.writeln('Wrote ${found.length} candidates for explicit review.');
    return;
  }
  final allowlist = File(_allowlistPath).existsSync()
      ? jsonDecode(File(_allowlistPath).readAsStringSync())
            as Map<String, dynamic>
      : <String, dynamic>{};
  final missing = found.entries
      .where((e) => !allowlist.containsKey(e.key))
      .map((e) => e.value)
      .toList();
  final stale = allowlist.keys.where((key) => !found.containsKey(key)).toList();
  if (args.contains('--json')) {
    stdout.writeln(const JsonEncoder.withIndent('  ').convert(missing));
  } else {
    for (final item in missing) {
      stdout.writeln('${item['file']}:${item['line']}: ${item['text']}');
    }
    for (final key in stale) {
      stdout.writeln('Stale exemption: $key');
    }
    stdout.writeln(
      '${missing.length} unreviewed UI literals; ${found.length - missing.length} reviewed literals; ${stale.length} stale exemptions.',
    );
  }
  if (allowlist.values.any(
    (v) => v is! String || v.trim().isEmpty || v == 'REVIEW REQUIRED',
  )) {
    stderr.writeln('Every exemption needs a specific review reason.');
    exitCode = 1;
  }
  if (missing.isNotEmpty || stale.isNotEmpty) exitCode = 1;
}

class _Literal {
  final int offset;
  final String text;
  const _Literal(this.offset, this.text);
}

class _UiLiterals extends RecursiveAstVisitor<void> {
  final void Function(_Literal) report;
  _UiLiterals(this.report);

  void inspect(Expression expression) {
    if (expression is StringInterpolation) {
      // Variable names and dynamic values are not translatable copy. Only
      // inspect the literal text around interpolations, so `'$count'` does
      // not become a false-positive while `'Error: $details'` still does.
      final text = expression.elements
          .whereType<InterpolationString>()
          .map((part) => part.value)
          .join();
      report(_Literal(expression.offset, text));
    } else if (expression is StringLiteral) {
      report(_Literal(expression.offset, expression.stringValue ?? ''));
    } else if (expression is ConditionalExpression) {
      inspect(expression.thenExpression);
      inspect(expression.elseExpression);
    } else if (expression is BinaryExpression &&
        expression.operator.lexeme == '+') {
      inspect(expression.leftOperand);
      inspect(expression.rightOperand);
    }
  }

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final type = node.constructorName.type.toSource().split('.').last;
    final args = node.argumentList.arguments;
    if ({'Text', 'SelectableText'}.contains(type) &&
        args.isNotEmpty &&
        args.first is! NamedExpression)
      inspect(args.first);
    if (type == 'TextSpan') {
      for (final arg in args.whereType<NamedExpression>()) {
        if (arg.name.label.name == 'text') inspect(arg.expression);
      }
    }
    // Only inspect named properties on widgets whose values are rendered as
    // copy. Generic `title:`/`description:` fields also occur on domain
    // models and data records, where they are not UI literals.
    const renderedProperties = <String, Set<String>>{
      'InputDecoration': {
        'counterText',
        'errorText',
        'helperText',
        'hintText',
        'labelText',
        'prefixText',
        'suffixText',
      },
      'Tooltip': {'message'},
      'Icon': {'semanticLabel'},
      'Semantics': {'hint', 'label', 'value'},
      'MaterialApp': {'title'},
      'CupertinoApp': {'title'},
      'SearchBar': {'hintText'},
    };
    for (final arg in args.whereType<NamedExpression>()) {
      if (renderedProperties[type]?.contains(arg.name.label.name) ?? false) {
        inspect(arg.expression);
      }
    }
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    if ({'Text', 'SelectableText'}.contains(node.methodName.name)) {
      final args = node.argumentList.arguments;
      if (args.isNotEmpty && args.first is! NamedExpression)
        inspect(args.first);
    }
    super.visitMethodInvocation(node);
  }

}
