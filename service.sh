#!/system/bin/sh

android_user=0
aod_resource=android:bool/config_dozeAlwaysOnDisplayAvailable

apply_overlay() {
    overlay_name=NativeAOD_$1
    resource=$2

    # Some ROMs accept --user only when enabling the overlay.
    if ! /system/bin/cmd overlay fabricate --target "${resource%%:*}" \
        --name "$overlay_name" "$resource" 0x12 1; then
        /system/bin/log -p e -t NativeAOD "Could not fabricate $overlay_name"
    elif ! /system/bin/cmd overlay enable --user "$android_user" "com.android.shell:$overlay_name"; then
        /system/bin/log -p e -t NativeAOD "Could not enable $overlay_name"
    fi
}

# Wait for the framework, but stop if Android never finishes booting.
boot_wait=0
until [ "$(/system/bin/getprop sys.boot_completed)" = "1" ]; do
    if [ "$boot_wait" -ge 300 ]; then
        /system/bin/log -p e -t NativeAOD "Android did not finish booting within five minutes"
        exit 1
    fi
    sleep 2
    boot_wait=$((boot_wait + 2))
done
sleep 3

apply_overlay Display "$aod_resource"
apply_overlay Wallpaper android:bool/config_dozeSupportsAodWallpaper
apply_overlay PulsePickup android:bool/config_dozePulsePickup
apply_overlay LockscreenShortcuts com.android.systemui:bool/custom_lockscreen_shortcuts_enabled

if ! aod_available=$(/system/bin/cmd overlay lookup --user "$android_user" android "$aod_resource") ||
    [ "$aod_available" != "true" ]; then
    /system/bin/log -p e -t NativeAOD "AOD is still unavailable after applying overlays"
    exit 1
fi

if ! aod_preference=$(/system/bin/settings --user "$android_user" get secure doze_always_on); then
    /system/bin/log -p e -t NativeAOD "Could not read the saved AOD setting"
    exit 1
fi
if [ "$aod_preference" != "1" ]; then
    exit 0
fi

# A new tag notifies SystemUI of the settings update while keeping AOD on.
if ! IFS= read -r boot_id < /proc/sys/kernel/random/boot_id || [ -z "$boot_id" ]; then
    /system/bin/log -p e -t NativeAOD "Could not read the boot ID for the AOD refresh"
    exit 1
fi

if ! /system/bin/settings --user "$android_user" put secure doze_always_on 1 "NativeAOD:$boot_id"; then
    /system/bin/log -p e -t NativeAOD "Could not refresh the saved AOD setting"
    exit 1
fi
