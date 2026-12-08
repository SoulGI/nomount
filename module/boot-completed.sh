#!/system/bin/sh
MODDIR=${0%/*}
. "$MODDIR/common.sh"

if [ -f "$BOOT_SEMAPHORE" ]; then
    rm -f "$BOOT_SEMAPHORE"
    klog "boot completed safely."
fi

# A safe mode that NoMount enabled by itself is only meant to break a bootloop:
# this boot went through, so drop it and let the next boot inject again.
if [ -f "$AUTO_SAFEMODE_MARKER" ]; then
    rm -f "$AUTO_SAFEMODE_MARKER" "$NOMOUNT_DATA/disable"
    sed -i "s|^description=.*|description=$BASE_DESC|" "$PROP_FILE"
    klog "auto safe mode cleared after a normal boot"
fi

if [ -f "$DUMP_RULES_FLAG" ]; then
    dump_all_rules_logcat "on boot" || true
fi

exit 0
