# MBParkingUpdateDisabler

> [!IMPORTANT]
> This tweak is provided for educational purposes only. It modifies the Daimler ParkingPilot app to disable the forced update popup. Use at your own risk. The author is not responsible for any misuse or violations of the app's terms of service.

# MBParkingUpdateDisabler for Mercedes-Benz Parking Application

This tweak completely removes the annoying "update app" popup that appears when the app detects a newer version. It works by hooking the internal version check function and forcing it to always return `0`, effectively tricking the app into thinking no update is available, thus granting uninterrupted access to the app.

## Background: Why the Update Popup Appears

The **Mercedes-Benz Parking** application (originally developed by Daimler) has been **discontinued** and replaced by the new **Mercedes-Benz Remote Parking** app. The new app only supports newer vehicle models and is not compatible with older cars.

Because the original app is no longer maintained, its backend services may still trigger an "update available" popup even though no compatible update exists. This leaves users of older vehicles with a non‑functional app. MBParkingUpdateDisabler removes that popup, allowing continued use of the original ParkingPilot app on unsupported cars.

## The History

While using the ParkingPilot app, I noticed that after a certain date it started showing a full‑screen popup demanding an update, even though the update was no longer available on the App Store. I decided to reverse‑engineer the app using Frida and IDA to locate the responsible code. I found a function at offset `0x1b31c0` that performed a version check and set an `isAppExpired` flag. By hooking that function and forcing it to return `0`, the popup disappeared. This tweak is the result of that research.

## Restrictions

Please refrain from opening issues about the following, as they are server‑sided or beyond the scope of this tweak:

- **Actual app functionality** – This tweak only removes the update popup. It does not grant any premium features or bypass server‑side checks.
- **App updates** – If the app is updated, the offset may change, and the tweak will need to be updated accordingly.
- **Connectivity issues** – This tweak does not interfere with the app's network requests; it only modifies a local function.
- **ellekit compatibility** – This tweak depends on ellekit. Make sure you have ellekit installed (available via Havoc or your package manager). It is required for the hooking to work.

## How It Works

The original app contains a function at offset `0x1b31c0` (relative to the app's base address) that performs a version check. This function returns an integer; a non‑zero value eventually sets an `isAppExpired` flag and triggers the update popup.

The tweak uses **ellekit** (a substrate-compatible hooking library for rootless/roothide) to redirect calls to this function to our own implementation, which simply returns `0`. The hook is placed in the tweak's constructor, which runs as soon as the app loads.

The offset was identified by:

- Using Frida to trace the function calls that occurred when the popup appeared.
- Dumping the app's binary and analysing the disassembly in IDA to locate the exact function and its offset.

The tweak is designed for **arm64** devices (compatible with arm64e via ellekit) and has been tested on iOS 17.0 with roothide.

## Support

MBParkingUpdateDisabler has always been free and open‑source. If you'd like to support the development, you can contribute by opening pull requests, reporting bugs, or donating crypto. Donations help keep the project alive and fund the automatic release workflow.

---

**Found a bug or have a suggestion?** Feel free to open an issue or submit a pull request!