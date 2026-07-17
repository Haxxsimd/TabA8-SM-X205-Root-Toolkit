# Magisk modules for SM-X205 (stock + Magisk 30.7)

Downloaded: 2026-07-17 from official GitHub releases.

## Files

| File | Source | Role |
|------|--------|------|
| `Shamiko-v1.2.5-414-release.zip` | [LSPosed](https://github.com/LSPosed/LSPosed.github.io/releases/tag/shamiko-414) | Hide root / Zygisk from apps |
| `PlayIntegrityFork-v17.zip` | [osm0sis](https://github.com/osm0sis/PlayIntegrityFork/releases/tag/v17) | **Recommended** Play Integrity helper |
| `ALTERNATE-PlayIntegrityFix_v4.7-inject-s.zip` | [KOWX712](https://github.com/KOWX712/PlayIntegrityFix/releases/tag/v4.7-inject-s) | Alternate PIF — use **only if** PIFork is not enough |

**Install only ONE Play Integrity module at a time.** Prefer PIFork first.

## Magisk settings before flashing

1. Magisk app → **Settings**
2. **Zygisk** = ON
3. **Enforce DenyList** = ON
4. Open **Configure DenyList** and check apps that detect root (banks, Wallet, work apps, etc.)
5. Reboot once

### Shamiko note
With Shamiko installed, many guides say to leave apps on the DenyList **configured** but Shamiko does the real hiding.  
If Shamiko status is wrong: Magisk → Modules should show Shamiko as working after reboot.

Do **not** also install Zygisk Assistant / similar hide modules while using Shamiko unless you know you need them.

## Install order (recommended)

1. `Shamiko-v1.2.5-414-release.zip`
2. Reboot
3. `PlayIntegrityFork-v17.zip`
4. Reboot
5. Test Play Store / one banking app

### Install methods

**A — Magisk app (easiest)**  
1. Copy zips to tablet Downloads  
2. Magisk → Modules → **Install from storage** → pick zip → Reboot  

**B — ADB push then Magisk**

```bat
..\scripts\push-modules.bat
```

Then Magisk → Install from storage → `/sdcard/Download/MagiskModules/`

**C — ADB magisk CLI** (if `su` works)

```bat
adb shell su -c 'magisk --install-module /sdcard/Download/MagiskModules/Shamiko-v1.2.5-414-release.zip'
adb reboot
```

## After install checklist

1. Magisk still shows installed / Zygisk yes  
2. Modules list: both enabled, no red error  
3. Optional: install **Play Integrity API Checker** from Play Store and see Device / Basic  
4. If apps still detect root: add them to DenyList, clear that app’s data, reboot  

## If something bootloops

- Boot with **volume key** Magisk safe mode if available, or  
- TWRP → file manager → delete folder under `/data/adb/modules/` for the bad module, or  
- `adb shell su -c 'rm -rf /data/adb/modules/playintegrityfix'` (names vary)

## SHA256

```
308D31B2F52A80E49EB58F46BC4C764A6588A79E4B8D101B44860832023F88B4  Shamiko-v1.2.5-414-release.zip
69115ACDEBA904A3B82882851CF3CB6C27AEF5BFB6AA57C1988AB3A4C0BB8C87  PlayIntegrityFork-v17.zip
3A5FA1AC31154A1526AF309ECD86B784C75A2C2F17A54E570369A3691A9AD9E6  ALTERNATE-PlayIntegrityFix_v4.7-inject-s.zip
```
