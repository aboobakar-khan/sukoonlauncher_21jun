import 'package:sukoon_launcher/widgets/religious_content_notice.dart';
import '../l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

const _paper = Color(0xfff8f6ef);
const _ink = Color(0xff232e27);
const _muted = Color(0xff505e53);
const _green = Color(0xff315742);
const _upiId = '8171114186@ibl';
final _upi = Uri.parse(
  'upi://pay?pa=$_upiId&pn=Abu%20Bakar&cu=INR&tn=Donation%20for%20Sukoon%20Launcher',
);
final _kofi = Uri.parse('https://ko-fi.com/aboobakar');
final _verse = Uri.parse('https://quran.com/2/195');
final _embed = Uri.https('quran.com', '/embed/v1', {
  'verses': '2:195',
  'translations': '131',
  'audio': 'false',
});

class DonationScreen extends StatelessWidget {
  const DonationScreen({super.key});

  Future<void> _give(BuildContext context, Uri destination) async {
    try {
      if (await launchUrl(destination, mode: LaunchMode.externalApplication)) {
        return;
      }
    } on Exception {
      // Show the same recovery for a missing handler or a failed handoff.
    }
    if (!context.mounted) return;
    if (destination == _upi) {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(context.l10n.donationUpiTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.donationUpiInstructions),
              SizedBox(height: 12),
              SelectableText(_upiId),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(context.l10n.commonClose),
            ),
            FilledButton(
              onPressed: () async {
                await Clipboard.setData(const ClipboardData(text: _upiId));
                if (ctx.mounted) Navigator.pop(ctx);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(context.l10n.donationUpiCopied)),
                  );
                }
              },
              child: Text(context.l10n.donationCopyUpi),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.donationKofiError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _paper,
      appBar: AppBar(
        title: Text(context.l10n.donationSupportTitle),
        backgroundColor: _paper,
        foregroundColor: _ink,
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.l10n.donationHeading,
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 34,
                      height: 1.14,
                      color: _ink,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    context.l10n.donationDeveloperMessage,
                    style: TextStyle(color: _muted, fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.l10n.donationDeveloperSignature,
                    style: TextStyle(color: _green, fontSize: 14),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: _green,
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(50),
                    ),
                    icon: const Icon(Icons.favorite_outline, size: 19),
                    label: Text(context.l10n.donationGiveUpi),
                    onPressed: () => _give(context, _upi),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _green,
                      minimumSize: const Size.fromHeight(48),
                    ),
                    onPressed: () => _give(context, _kofi),
                    child: Text(context.l10n.donationGiveKofi),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.l10n.donationVoluntaryNotice,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: _muted, fontSize: 12, height: 1.4),
                  ),
                  const SizedBox(height: 26),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0xffe9eee5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(18, 20, 18, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'وَأَحۡسِنُوٓاْۚ إِنَّ ٱللَّهَ يُحِبُّ ٱلۡمُحۡسِنِينَ',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: _green,
                              fontFamily: 'serif',
                              fontSize: 25,
                              height: 1.65,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const ReligiousContentNotice.english(
                            color: _muted,
                            child: Text(
                              '“And do good, for Allah certainly loves the good-doers.”',
                              style: TextStyle(
                                color: _ink,
                                fontFamily: 'serif',
                                fontSize: 20,
                                height: 1.35,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Al-Baqarah 2:195 · excerpt\nDr. Mustafa Khattab, The Clear Quran',
                            style: TextStyle(
                              color: _muted,
                              fontSize: 12,
                              height: 1.5,
                            ),
                          ),
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: _green,
                              ),
                              onPressed: () => showModalBottomSheet<void>(
                                context: context,
                                isScrollControlled: true,
                                useSafeArea: true,
                                builder: (_) => const FractionallySizedBox(
                                  heightFactor: .78,
                                  child: _VerseReader(),
                                ),
                              ),
                              child: Text(context.l10n.donationReadFullVerse),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _VerseReader extends StatefulWidget {
  const _VerseReader();
  @override
  State<_VerseReader> createState() => _VerseReaderState();
}

class _VerseReaderState extends State<_VerseReader> {
  late final WebViewController controller;
  bool failed = false;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    controller = WebViewController();
    _load();
  }

  Future<void> _load() async {
    try {
      await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
      await controller.setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            final url = Uri.tryParse(request.url);
            return url?.scheme == 'https' && url?.host == 'quran.com'
                ? NavigationDecision.navigate
                : NavigationDecision.prevent;
          },
          onPageFinished: (_) {
            if (mounted) setState(() => loading = false);
          },
          onWebResourceError: (error) {
            if (mounted && error.isForMainFrame == true) {
              setState(() => failed = true);
            }
          },
        ),
      );
      await controller.loadRequest(_embed);
    } on Exception {
      if (mounted) setState(() => failed = true);
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      ListTile(
        title: Text(context.l10n.donationVerseTitle),
        trailing: CloseButton(onPressed: () => Navigator.pop(context)),
      ),
      if (loading && !failed) const LinearProgressIndicator(),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: ReligiousContentNotice.english(color: _muted),
      ),
      Expanded(
        child: failed
            ? Center(
                child: TextButton(
                  onPressed: () async {
                    try {
                      if (await launchUrl(
                        _verse,
                        mode: LaunchMode.externalApplication,
                      )) {
                        return;
                      }
                    } on Exception {
                      // The message below also handles a missing browser.
                    }
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(context.l10n.donationVerseBrowserError),
                        ),
                      );
                    }
                  },
                  child: Text(context.l10n.donationOpenVerseBrowser),
                ),
              )
            : WebViewWidget(controller: controller),
      ),
    ],
  );
}

void showDonationScreen(BuildContext context) {
  Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => const DonationScreen()));
}
