#!/usr/bin/env python3
"""Run an already-built QA profile APK and save reproducible device results.

No dependencies. The fixed isolated package protects the installed launcher's
preferences. Build with ORG_GRADLE_PROJECT_sukoonQa=true. Never clears data.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import time

PACKAGE = 'com.sukoon.launcher.l10nqa'
COMPONENT = PACKAGE + '/com.sukoon.launcher.MainActivity'


def inspect_apk(path):
    """Refuse to install a production launcher artifact, even if mislabelled QA."""
    candidates = [Path(found)] if (found := shutil.which('aapt')) else []
    sdk = os.environ.get('ANDROID_SDK_ROOT') or os.environ.get('ANDROID_HOME')
    local = Path('android/local.properties')
    if not sdk and local.exists():
        match = re.search(r'^sdk\.dir=(.+)$', local.read_text(), re.M)
        sdk = match.group(1) if match else None
    if sdk:
        candidates.extend(sorted((Path(sdk) / 'build-tools').glob('*/aapt'), reverse=True))
    aapt = next((p for p in candidates if p.is_file()), None)
    if aapt is None:
        raise RuntimeError('aapt is required to verify the APK package before installation.')
    badging = subprocess.check_output([str(aapt), 'dump', 'badging', str(path)], text=True)
    match = re.search(r"^package: name='([^']+)'", badging, re.M)
    if not match or match.group(1) != PACKAGE:
        raise RuntimeError('Refusing to install an APK outside the isolated QA package.')
    return {'path': str(path.resolve()), 'sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
            'bytes': path.stat().st_size, 'package': PACKAGE}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('serial')
    parser.add_argument('--apk', type=Path)
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--mode', choices=['launcher', 'reader'], default='reader')
    parser.add_argument('--dart', default=shutil.which('dart') or 'dart')
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)

    def adb(*command):
        return subprocess.check_output(['adb', '-s', args.serial, *command], text=True)

    def memory():
        raw = adb('shell', 'dumpsys', 'meminfo', PACKAGE)
        return {key: int(value) for key, value in re.findall(
            r'(TOTAL PSS|TOTAL RSS|TOTAL SWAP PSS):\s+(\d+)', raw)}

    artifact = inspect_apk(args.apk) if args.apk else None
    if args.apk:
        print(adb('install', '--no-streaming', '-r', str(args.apk)), flush=True)
    adb('shell', 'input', 'keyevent', 'KEYCODE_WAKEUP')
    adb('shell', 'wm', 'dismiss-keyguard')
    result = {'model': adb('shell', 'getprop', 'ro.product.model').strip(),
              'android': adb('shell', 'getprop', 'ro.build.version.release').strip(),
              'package': PACKAGE, 'mode': args.mode}
    if artifact:
        result['artifact'] = artifact
    if args.mode == 'launcher':
        result['cold'], result['warm'] = [], []
        for _ in range(5):
            adb('shell', 'am', 'force-stop', PACKAGE)
            time.sleep(1)
            raw = adb('shell', 'am', 'start', '-W', '-n', COMPONENT)
            result['cold'].append({k: int(v) for k, v in re.findall(
                r'(ThisTime|TotalTime|WaitTime): (\d+)', raw)})
            time.sleep(2)
            adb('shell', 'am', 'start', '-a', 'android.settings.SETTINGS')
            time.sleep(.3)
            raw = adb('shell', 'am', 'start', '-W', '-n', COMPONENT)
            result['warm'].append({k: int(v) for k, v in re.findall(
                r'(ThisTime|TotalTime|WaitTime): (\d+)', raw)})
        time.sleep(5)
        focus = adb('shell', 'dumpsys', 'window')
        foreground = next((line.strip() for line in focus.splitlines() if 'mCurrentFocus=' in line), '')
        if PACKAGE not in foreground:
            raise RuntimeError('QA launcher is not foreground; do not use these startup samples.')
        result['foregroundVerified'] = True
        with (args.output / 'launcher.png').open('wb') as screenshot:
            subprocess.run(['adb', '-s', args.serial, 'exec-out', 'screencap', '-p'],
                           stdout=screenshot, check=True)
        result['settledMemoryKiB'] = memory()
        result['cpuSnapshot'] = '\n'.join(line for line in adb(
            'shell', 'dumpsys', 'cpuinfo').splitlines() if PACKAGE in line)
        (args.output / 'launcher.json').write_text(json.dumps(result, indent=2))
    else:
        adb('shell', 'am', 'force-stop', PACKAGE)
        adb('shell', 'am', 'start', '-n', COMPONENT)
        service = None
        deadline = time.monotonic() + 30
        while time.monotonic() < deadline:
            try:
                pid = adb('shell', 'pidof', PACKAGE).strip()
            except subprocess.CalledProcessError:
                # am start returns before Android necessarily forks the app.
                time.sleep(.3)
                continue
            logs = adb('logcat', '--pid=' + pid, '-d', '-s', 'flutter:I')
            matches = re.findall(r'listening on http://127\.0\.0\.1:(\d+)/(\S+)/', logs)
            if matches:
                service = matches[-1]
                break
            time.sleep(.3)
        if not service:
            raise RuntimeError('No QA VM service found. Build the integration target in profile mode.')
        port, token = service
        local = adb('forward', 'tcp:0', 'tcp:' + port).strip()
        try:
            environment = dict(os.environ, VM_SERVICE_URL=f'http://127.0.0.1:{local}/{token}/',
                               SEERAH_REPORT_DIR=str(args.output.resolve()))
            subprocess.run([args.dart, 'test_driver/seerah_performance_driver.dart'],
                           env=environment, check=True, timeout=480)
            report = json.loads((args.output / 'profile.json').read_text())
            measurements = report.get('measurements', {})
            if not measurements.get('studyAidsOpened') or not measurements.get('repositoryDisposedAfterExit'):
                raise RuntimeError('Incomplete reader report; performance run did not finish its checks.')
            time.sleep(3)
            result['afterNavigationMemoryKiB'] = memory()
            (args.output / 'device.json').write_text(json.dumps(result, indent=2))
        finally:
            subprocess.run(['adb', '-s', args.serial, 'forward', '--remove',
                            'tcp:' + local], capture_output=True, check=False)
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
