#!/system/bin/sh
# KSM deliberately remains disabled after boot. Enable it manually with ksm-on.
MODDIR=${0%/*}
chmod 0755 "$MODDIR/system/bin/"* 2>/dev/null
exit 0
