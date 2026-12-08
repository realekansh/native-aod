#!/system/bin/sh

set_perm "$MODPATH/service.sh" 0 0 0755 || abort "! Unable to set boot script permissions"
ui_print "- Reboot to apply the AOD overlay"
ui_print "- On first use, turn on AOD in Settings if it is off"
