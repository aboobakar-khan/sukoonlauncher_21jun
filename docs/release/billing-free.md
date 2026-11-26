# Billing-free release contract

Sukoon Launcher is completely free. Home, app drawer/search, Focus Timer,
Zen/Kahf Mode, blocking/App Timer, notification filtering, prayer features,
Quran/Islamic Hub, Dhikr, Qada/Nafl tracking, and customization must work without
purchase, trial, restoration, receipt verification, or remote entitlement checks.
Do not reintroduce Google Play Billing, RevenueCat, a replacement purchase SDK,
or a background purchase connection. A voluntary donation must never unlock a
feature or determine access. Play's update and review libraries are separate
from Play Billing and are not, by themselves, billing dependencies.

Old premium preferences are not an authorization source. Preserve existing Hive
boxes, SharedPreferences, histories, settings, and user state during upgrades;
do not clear storage to migrate away from billing. Existing paid subscriptions,
if any, are a separate Play Console/customer-support responsibility: removing
client billing code does **not** cancel recurring payments or issue refunds.

## Lightweight regression guard

Run the source/configuration check on changes and before release:

```sh
python3 -m unittest discover -s tool -p test_verify_no_billing.py
python3 tool/verify_no_billing.py
```

The script uses Python's standard library and scans dependency declarations,
the resolved lockfile/generated Flutter plugin inventory when present,
production Dart/native source, Gradle/catalog/ProGuard files, and all Android
source-set manifests. It rejects known billing SDK identities, billing
permissions, and billing metadata. Android telephony `SubscriptionManager`
and Google Play in-app update/review are intentionally allowed. It does not
mistake UI words such as “premium” for proof of a billing library.

A source-only PASS is **not** release artifact verification. Keep reports from
the same clean, successful build and run release mode. Do not feed stale or
truncated reports into the guard. The following commands describe the standard
release configuration; use the actual production flavor/configuration if added
later. Run each command successfully before advancing. Keep signing properties,
keystores, passwords, environment credentials, and logs containing secrets out
of version control and shared reports.

```sh
mkdir -p build/billing-audit
flutter pub deps --style=compact > build/billing-audit/flutter-deps.txt
cd android
./gradlew --console=plain :app:dependencies --configuration releaseRuntimeClasspath > ../build/billing-audit/android-deps.txt
./gradlew --console=plain :app:dependencyInsight --dependency com.android.billingclient --configuration releaseRuntimeClasspath > ../build/billing-audit/billing-insight.txt
cd ..
```

Inspect the manifest merger report for the actual release and the merged
manifest. Any billing declaration must be traced to its originating library.
Do not mask an unused SDK with `tools:node="remove"` or an arbitrary dependency
override. Remove the integration itself.

Build with the established signing configuration and record the exact AAB's
SHA-256, package ID, version code, and signing certificate fingerprint. Confirm
that the version code exceeds **every previously uploaded** Play version code;
repository version history alone cannot establish this. A missing upload key or
unknown highest version code is a release blocker to report, not a reason to
change signing identity or guess a version code.

For each module in the new AAB, use Google's bundletool to dump the compiled
manifest. A typical single-module Flutter release uses `base`:

```sh
java -jar "$BUNDLETOOL_JAR" dump manifest --bundle=build/app/outputs/bundle/release/app-release.aab --module=base > build/billing-audit/base-manifest.xml
```

Enumerate the bundle's `*/manifest/AndroidManifest.xml` entries (for example with
`unzip -l`) and repeat the dump for every module. Do not use raw binary string
searches to certify a protobuf manifest or DEX file. Build an APK set using
bundletool, extract the generated APKs, and inspect their DEX with official
`apkanalyzer dex packages --defined-only APK_PATH`, saving each report. Inspect
all relevant APKs/modules; a universal APK alone may not include every dynamic
feature if the application ever adds them. A generated APK set used only for
local inspection may use a local test certificate; this never changes the
production AAB's signature and must not be uploaded or treated as an upgrade
test of the signed production app.

R8 can rename billing classes. Inspect the same build's original-name
`build/app/outputs/mapping/release/mapping.txt` as well as the DEX package report
and resolved runtime graph. With real report filenames, run:

```sh
python3 tool/verify_no_billing.py --release \
  --pub-deps build/billing-audit/flutter-deps.txt \
  --gradle-deps build/billing-audit/android-deps.txt \
  --manifest build/billing-audit/base-manifest.xml \
  --dex-packages build/billing-audit/universal-dex.txt \
  --r8-mapping build/app/outputs/mapping/release/mapping.txt
```

Repeat `--manifest` and `--dex-packages` for additional module/APK reports. Pass
`--configuration YOUR_PRODUCTION_RUNTIME_CONFIGURATION` for a flavored build.
Release mode fails when a required report is missing, empty, invalid, or shows
known billing evidence. This validates the supplied reports; it cannot prove
that a person selected the right artifact or that Google Play has approved it.
Keep artifact hashes and report provenance in the engineering release report.

## Device and upgrade validation

Record PASS, FAIL, or NOT VERIFIED with the device/API level and artifact hash.
Do not replace a failed or unavailable device check with a source-level claim.

- Fresh installation: onboarding, launcher/default-home permissions, home,
  app drawer, search, settings, and free access to every feature.
- Upgrade using the unchanged application ID and compatible signing key:
  retain preferences, favorites/folders, purchased-user settings, prayer/Dhikr
  histories, and all other persisted state. Do not uninstall or clear data for
  this check.
- Airplane mode: launcher navigation, Focus Timer, Zen/Kahf Mode, blocking/App
  Timer, notification filtering, locally configured prayer reminders/tracking,
  bundled Quran/Islamic content, Dhikr, Qada/Nafl, themes, and settings. Content
  that explicitly requires an optional download should retain its documented
  offline behavior and must never request an entitlement connection.
- Arabic RTL and Indonesian: onboarding, settings, feature navigation, font
  scaling, and narrow-screen layout, including existing regression failures.
- Reboot/resume and background reminders: confirm existing native alarm,
  accessibility, notification, and blocker behavior without billing startup.

## Manual Google Play Console audit — no automatic publication

The policy screenshot establishes that Play detected an affected uploaded
artifact. It does not identify the affected version codes or prove that the
current source still includes that SDK. On the app's **Policy status** issue,
open **View app bundles** and record all affected version codes, track/release
names, and active status. Match these against App bundle explorer and the
release overview. Preserve screenshots/notes without exposing account secrets.

| Area | Manual check and required action |
| --- | --- |
| Production | Inspect the active release and any retained older artifacts serving device segments. Prepare a verified replacement that covers those devices; review rollout status and availability before releasing. |
| Open testing | Check every active test release and its included/retained version codes; replace affected artifacts or deactivate obsolete releases through the Console's supported flow. |
| Closed testing | Inspect **every** closed track, not only the most recent track. Record affected version codes and replace/deactivate obsolete active releases as appropriate. |
| Internal testing | Inspect active internal releases and included artifacts. Replace/deactivate obsolete affected releases even if only a small tester group uses them. |
| Active older bundles | In App bundle explorer, inspect supported devices and all releases using each affected version code. An artifact can continue serving a device segment after a newer release exists. Confirm no affected artifact remains active where Play requires an update. |
| In-app products | Review existing product IDs and activation state. Do not create replacements. Decide separately whether unused products should be deactivated; preserve transaction/support records. |
| Subscriptions | Review all subscription IDs, base plans, offers, and active subscribers. Preventing new purchases does not end existing subscriptions. Obtain an explicit business/support decision for any cancellation, communication, refund, or plan change. |
| Version/signing | Verify the new version code is greater than the highest previously uploaded code, the application ID is unchanged, and the upload certificate matches the app's registered upload key. |
| Policy status | After an authorized rollout and Play processing, recheck the policy issue and affected bundles. Only the Console's resulting state confirms clearance; a locally clean AAB is not Google approval. |

Do not upload/publish, deactivate live releases/products, cancel subscriptions,
issue refunds, or change Play Console settings without explicit authorization.
If paying subscribers exist, report them separately before taking any action.

## Official references

- [Billing deprecation policy](https://developer.android.com/google/play/billing/deprecation-faq)
- [Android manifest merging](https://developer.android.com/build/manage-manifests)
- [Gradle dependency inspection](https://docs.gradle.org/current/userguide/viewing_debugging_dependencies.html)
- [Google bundletool](https://github.com/google/bundletool)
- [APK Analyzer](https://developer.android.com/studio/debug/apk-analyzer)
- [apkanalyzer command reference](https://developer.android.com/tools/apkanalyzer)
- [Play app bundle management](https://support.google.com/googleplay/android-developer/answer/9844279)
