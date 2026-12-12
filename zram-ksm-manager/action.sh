#!/system/bin/sh
MODDIR=${0%/*}
exec "$MODDIR/system/bin/zram-switch"
