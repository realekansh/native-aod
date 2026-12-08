<h1 align="center">Native AOD</h1>
<p align="center">Enables native Always-on Display on compatible AOSP-based ROMs.</p>

---

## Features

- Enables native Always-On Display.
- Preserves your AOD settings across reboots.
- Enables AOD wallpaper, pickup pulse and lockscreen shortcuts on supported ROMs.

## Compatibility

You need root access and a ROM that supports fabricated overlays and has a working ambient display service.

**Root managers**:- 

- [x] KernelSU Next
- [ ] KernelSU
- [ ] Magisk
- [ ] APatch

**Devices and ROMs**:-

- [x] Redmi Note 13 5G — LineageOS 24
- [ ] Snapdragon-based devices
- [ ] Other AOSP-based ROMs

The release ZIP was installed through KernelSU Next on a Redmi Note 13 5G running LineageOS 24. AOD worked after reboot. Unchecked entries are untested.

> [!NOTE]
> Native AOD is intended mainly for OLED and AMOLED devices. Leaving AOD on continuously on an LCD device can significantly increase battery drain.

## Installation

1. Download the module ZIP from [Releases](/../../releases).
2. Install the ZIP in your root manager.
3. Reboot.

## Usage

Go to **Settings > Display > Always-on Display** and turn it on. If it isn't there, search Settings for **Always-on Display**.

## Uninstallation

1. Turn off Always-on Display in Settings.
2. Remove the module from your root manager.
3. Reboot your device.

> [!NOTE]
> If AOD remains active after rebooting, run
> `cmd overlay list --user 0` in a root shell.
> Disable any remaining module-created overlays using
> `cmd overlay disable --user 0 <overlay-id>`.
> Current overlays start with `com.android.shell:NativeAOD_`.
> Earlier builds used unprefixed names. Leave unrelated overlays untouched.

## Notes

- Your ROM and device determine which AOD options are available.
- The saved AOD setting is reapplied at boot for Android user 0.
