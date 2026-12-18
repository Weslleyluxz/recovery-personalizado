#!/system/bin/sh
# Grava o log do boot no /cache (partição de logs; não mexe em dados). Ajuda a saber onde travou.
D=/tmp/foxcache
mkdir -p $D
grep -q " /cache " /proc/mounts && D=/cache || mount -t ext4 /dev/block/bootdevice/by-name/cache $D 2>/dev/null
mkdir -p $D/recovery
for t in 5 10 15 30 60; do
  sleep $t
  { echo "=== $(date) +${t}s"; getprop | grep -E "twrp|init.svc|ro.boot" ; ls -l /dev/dri /dev/graphics 2>&1; dmesg | tail -n 400; tail -n 200 /tmp/recovery.log 2>/dev/null; } > $D/recovery/fox-boot.log 2>&1
  sync
done
[ "$D" = /tmp/foxcache ] && umount $D
