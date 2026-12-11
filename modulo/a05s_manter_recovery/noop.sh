#!/vendor/bin/sh
log -t install_recovery "desligado pelo modulo a05s_manter_recovery"
setprop vendor.ota.recovery.status 200
exit 0
