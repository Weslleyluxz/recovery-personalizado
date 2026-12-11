#!/system/bin/sh
# Roda antes do "class main", quando o vendor_flash_recovery seria iniciado.
MODDIR=${0%/*}
T=/vendor/bin/install-recovery.sh
[ -f "$T" ] || exit 0
chmod 0755 "$MODDIR/noop.sh"
chcon u:object_r:vendor_install_recovery_exec:s0 "$MODDIR/noop.sh" 2>/dev/null
mount -o bind "$MODDIR/noop.sh" "$T" && log -t a05s_manter_recovery "install-recovery.sh desligado"
