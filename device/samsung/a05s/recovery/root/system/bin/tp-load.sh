#!/system/bin/sh
# Carrega o toque Himax depois da interface. Cada módulo tem 15 s; se travar, o resto do recovery segue.
sleep 6
M=/lib/modules
for k in lct_tp cmd tp_info mbhc_dlkm hx83112f; do
  if [ -f $M/$k.ko ]; then
    timeout 15 insmod $M/$k.ko && echo "tp-load: $k ok" > /dev/kmsg || echo "tp-load: $k FALHOU" > /dev/kmsg
  fi
done
