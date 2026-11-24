# Sukoon Launcher performance and reliability

The reference is local checkpoint `5a4ef90`, based on `3c7ce71`. The checkpoint includes the Android signing configuration fix and the library dashboard layout repair.

## Findings in priority order

1. Cold launch opened 25 Hive boxes and initialized an alarm dispatcher even when no alarm needed scheduling. Four shared boxes now open before the first frame. Feature data and the secondary alarm engine initialize on demand. A failed Hive open now propagates the error and preserves the box.
2. Library navigation delayed content until after the transition and loaded multiple collections in the background. The library and Deen Mode now build reader screens during navigation. The Quran list reads a 19,003-byte, 114-surah index before opening the 2,425,976-byte English text asset. Dua categories are indexed once. Seerah builds from bundled chapters off the UI isolate and tolerates an invalid optional chapter.
3. Drawer discovery rewrote existing entries and search repeatedly normalized labels. Package events now update individual entries, full refreshes retain custom names, and the search path reuses normalized labels. The folder strip and alphabet sidebar share the grouped drawer data.
4. Hadith chapter navigation can use disk-cached chapters. Online pagination retains successful pages for retry, and interrupted downloads no longer mark a collection complete. Notification updates use native events. Minute-only clock faces schedule their next visible update at the minute boundary.

## Device measurements

Samsung SM-S721B, Android API 36, portrait 1080 × 2340, arm64 Flutter profile mode. Five samples per build. The optimized sample predates the final reader and alarm fixes.

| Measurement | Checkpoint | Optimized sample |
| --- | ---: | ---: |
| Cold launch, median Android ActivityManager TotalTime | 410 ms | 370 ms |
| Return to existing task, median ActivityManager WaitTime | 75 ms | 39 ms |
| Settled process PSS, one sample | 697,942 KiB | 532,600 KiB |

The cold test backgrounds the launcher, kills its process, then starts its home activity. The return test brings the existing task forward from Android settings. PSS varies with system conditions. SurfaceFlinger baseline drawer presentation intervals were 8.33/8.58/8.82 ms at p50/p95/p99 over 1,043 intervals. A matched final frame sample is outstanding.

To repeat on an unlocked test device with the profile APK installed, run `bash scripts/profile_launcher.sh SERIAL` followed by `python3 scripts/profile_drawer_frames.py SERIAL`. The script interrupts the running launcher process five times.

## Validation and limits

On the Samsung, the library opened Al-Anfal, Morning Adhkar, the Bukhari Revelation chapter and the first Seerah unit. Back navigation returned to the dashboard. The host suite exercises narrow layouts, offline content, pagination, search, notifications and independent alarm scheduling. The release R8 task succeeded during development. Production signing, reboot delivery, multi-device compatibility, sustained battery drain, ANR rates and end-to-end input latency remain unverified.
