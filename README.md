# Galaxy Tab A8 SM-X205 (LTE) — Root + Custom ROM Toolkit

Personal Windows toolkit archive for **Samsung Galaxy Tab A8 10.5" LTE (SM-X205)**.

Includes drivers, Odin, platform-tools, unofficial TWRP, Magisk, recommended Magisk modules, helper scripts, and step-by-step notes.

> **Read [DISCLAIMER.md](DISCLAIMER.md) first.** Bootloader unlock trips Knox permanently. Flashing can brick the device.

**Local clone path (this PC):** `D:\Software\TabA8-SM-X205-Root-Toolkit`

## Contents

| Folder | Contents | Version / notes |
|--------|----------|-----------------|
| `01-Samsung-USB-Driver` | Samsung USB Driver installer | v1.9.0.0 (~35 MB) |
| `02-Odin` | Odin flash tool | **Odin3 v3.14.4** |
| `03-Platform-Tools` | Google ADB + Fastboot | **platform-tools 37.0.0** |
| `04-TWRP` | Unofficial TWRP for Tab A8 | Prefer **TWRP-3.7.x-SM-X205-XDA-community-ODIN.tar** |
| `05-Magisk` | Official Magisk app | **v30.7** (APK + ZIP copy for TWRP) |
| `06-GSI-ROMs-Place-Here` | Drop your chosen GSI `.img` here | Not pre-downloaded — you choose |
| `07-Stock-Firmware-Backup-Place-Here` | Stock firmware for unbrick | Get via Frija / SamFW for **exact** model + CSC |
| `08-Magisk-Modules` | Shamiko + PlayIntegrityFork | See folder README |
| `scripts` | Helper batch files | Open tools, check ADB, push modules |

### Recommended TWRP file (use this in Odin AP)

```
04-TWRP\TWRP-3.7.x-SM-X205-XDA-community-ODIN.tar
```

Backup / alternate (GitHub experimental gta8lte build):

```
04-TWRP\TWRP-gta8lte-SM-X205-0.0.1-ODIN.tar
```

### Magisk for TWRP Install

Use either file (same content):

- `05-Magisk\Magisk-v30.7.zip` ← flash in TWRP  
- `05-Magisk\Magisk-v30.7.apk` ← install as normal app after reboot  

**Source:** https://github.com/topjohnwu/Magisk/releases/tag/v30.7 (official only)

---

## Critical warnings (read before anything)

1. **Bootloader unlock factory-resets the tablet and permanently trips Knox (0x1).** Samsung Pay, Secure Folder, some banking apps, and warranty-related Knox features will not work as before.
2. **OEM unlocking must stay ON** before unlock and often after setup — re-check after first setup wizard.
3. **Wrong firmware / wrong recovery can soft-brick.** Always match SM-X205 (not SM-X200 only builds if a guide says model-specific). The community TWRP listed above is reported working on **both** SM-X200 and SM-X205.
4. **Dynamic partitions:** Do **not** wipe System / Super casually. Format Data + wipe Dalvik/Cache only unless a guide says otherwise.
5. **After flashing TWRP with Auto Reboot OFF**, you must boot **straight into recovery**. If stock recovery boots once, it may overwrite TWRP.
6. **GSI flash must be in FastbootD (userspace), not classic bootloader fastboot.**
7. Cracked screen: software flashing still works; navigation may need ADB if touch is unreliable.

---

## One-time PC setup (do this first)

### 1. Install Samsung USB Driver

1. Right-click `01-Samsung-USB-Driver\INSTALL-DRIVER.bat` → **Run as administrator**  
   (or run `SAMSUNG_USB_Driver_for_Mobile_Phones_v1.9.0.0.exe` as admin)
2. Finish the wizard, reboot PC if prompted.

Official Samsung developer page (if you prefer):  
https://developer.samsung.com/android-usb-driver

### 2. Confirm ADB / Fastboot

Open a **new** PowerShell or CMD (PATH was updated for this toolkit):

```bat
adb version
fastboot --version
```

Or use:

```bat
scripts\check-tools.bat
```

### 3. On the tablet (Developer options)

You said Developer options + OEM unlocking are already on. Also enable:

- **USB debugging**
- Prefer USB mode **File Transfer (MTP)** when connected

Authorize the RSA fingerprint prompt on the tablet when you first run `adb devices`.

---

## Full process (SM-X205)

### STEP 0 — Backup & notes

- Note **Build number / baseband** from Settings → About tablet.  
- Optional: download full stock firmware for your CSC (SamFW / Frija) into `07-Stock-Firmware-Backup-Place-Here` **before** you unlock.
- Charge tablet ≥ 50%.
- Use a good USB data cable (not charge-only) and preferably a rear USB port on a desktop.

### STEP 1 — Unlock bootloader

1. Power off the tablet completely.
2. Hold **Volume Up + Volume Down**, plug USB into PC (keep holding).
3. Download / warning screen appears → **long-press Volume Up** to enter unlock menu.
4. Confirm unlock with Volume Up.
5. Tablet wipes and reboots. Complete setup enough to re-enable:
   - Developer options  
   - **OEM unlocking** (must remain on)  
   - **USB debugging**
6. Knox is now tripped permanently.

### STEP 2 — Flash TWRP with Odin

1. Power off → enter **Download Mode** again (Vol Up + Vol Down + USB).
2. Short-press Volume Up to continue into Download Mode.
3. Run as admin:

```
02-Odin\Odin3_v3.14.4\Odin3_v3.14.4.exe
```

Or: `scripts\open-odin.bat`

4. Odin should show **Added!** and a COM port (e.g. COM3).
5. **Options** tab:
   - **Uncheck Auto Reboot**
   - Leave F. Reset Time checked (default)
6. **AP** slot → select:

```
04-TWRP\TWRP-3.7.x-SM-X205-XDA-community-ODIN.tar
```

7. Click **Start** → wait for **PASS!** (green).
8. **Immediately** force boot to recovery (do not let stock system reboot):
   - Hold **Volume Down + Power** until screen blanks  
   - Instantly switch to **Volume Up + Power** and hold until TWRP appears  
   (If this fails once, re-flash TWRP and try again — timing matters.)

### STEP 3 — TWRP first-time prep

In TWRP:

1. Allow modifications if prompted.
2. **Wipe → Format Data** → type `yes` (decrypts / clears encryption; **wipes internal data**).
3. **Advanced Wipe** → wipe **Dalvik / ART Cache** and **Cache** only.  
   **Do not wipe System or Super** unless a specific GSI guide requires it.
4. Reboot to Recovery (not System) if asked, so TWRP stays.

### STEP 4 — Root with Magisk (optional but recommended)

1. Copy Magisk to the tablet:

```bat
adb push "D:\Software\TabA8-SM-X205-Root-Toolkit\05-Magisk\Magisk-v30.7.zip" /sdcard/
```

Or use MTP / SD card.

2. In TWRP: **Install** → select `Magisk-v30.7.zip` → swipe to flash.
3. Optionally flash **Samsung multidisabler** if your XDA guide recommends it (for encryption / stock recovery restore issues). Not bundled here — download from the Tab A8 XDA thread when needed.
4. Reboot → System.
5. Open Magisk app (install APK if needed) and complete any **Additional setup / Direct Install** prompt, then reboot.
6. Verify:

```bat
adb shell su -c id
```

### STEP 5 — Install a GSI custom ROM (after you choose one)

Place your extracted **system GSI** as something like:

```
06-GSI-ROMs-Place-Here\system.img
```

Typical flow (varies slightly by guide):

1. Boot **TWRP** → reboot to **Fastboot** / FastbootD (TWRP menu: Reboot → Fastboot).
2. On PC:

```bat
cd /d D:\Software\TabA8-SM-X205-Root-Toolkit\03-Platform-Tools\platform-tools
fastboot devices
fastboot flash system "D:\Software\TabA8-SM-X205-Root-Toolkit\06-GSI-ROMs-Place-Here\system.img"
fastboot reboot
```

3. First boot can take **5–15+ minutes**. Do not interrupt.
4. If it bootloops: re-enter TWRP / Download Mode, restore stock firmware with Odin (BL+AP+CP+CSC), start over.

**GSI tips for SM-X205 (LTE):**

- Prefer images from recent XDA GSI lists for Tab A8 (LineageOS GSI, Pixel Experience, Evolution X, etc.).
- Use **arm64** builds, usually **bvN / bgN** (with or without GApps) matching the guide.
- LTE/modem quirks exist on some Android 15+ GSIs — check recent SM-X205 reports before flashing.
- Some guides restore stock recovery after GSI flash; follow the GSI-specific thread.

---

## Helper scripts

| Script | Purpose |
|--------|---------|
| `scripts\open-odin.bat` | Launch Odin as admin |
| `scripts\check-tools.bat` | Show ADB/fastboot versions + devices |
| `scripts\adb-shell.bat` | Open adb shell |
| `scripts\push-magisk.bat` | Push Magisk zip to `/sdcard/` |
| `01-Samsung-USB-Driver\INSTALL-DRIVER.bat` | Run driver installer |

---

## Recovery / unbrick (stock)

1. Download exact firmware for **SM-X205** + your region CSC (SamFW / Frija).
2. Extract BL, AP, CP, CSC (or HOME_CSC to try to keep data).
3. Odin: load each into matching slots → **Start**.
4. This returns you to stock One UI (Knox remains tripped).

---

## Best XDA references (verify before flashing)

- Tab A8 forum: https://xdaforums.com/f/samsung-galaxy-tab-a8-2021.12485/
- Success story SM-X205: search “My Success Story” SM-X205 on XDA  
- GSI list for SM-X200/X205: search “[GSI LIST]” on the Tab A8 forum  
- Root guide SM-X200/X205: search “GUIDE Root Samsung Galaxy Tab A8”

Community TWRP builds are **unofficial**. Cross-check the latest posts for your **bootloader / binary version** before flashing.

---

## After you pick a ROM

Tell me:

1. Exact **firmware / build number** (About tablet)  
2. Chosen **GSI name + Android version**  
3. Whether you want **root (Magisk)** and **GApps**  

…and I can give you exact flash commands for that image only.
