#!/system/bin/sh
MODDIR=${0%/*}
"$MODDIR/system/bin/zram-switch"
RC=$?
tail -n 25 /data/adb/nebula-zram-ksm.log 2>/dev/null
exit "$RC"
