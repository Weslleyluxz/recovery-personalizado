#!/system/bin/sh
# Testa a cadeia de criptografia do A05s com o OrangeFox já aberto (v3).
# Uso: adb shell cripto-teste.sh   |   cripto-teste.sh parar
# Não grava nada: persist e efs são montadas somente leitura pelo init.recovery.cripto.rc.
LOG=/tmp/cripto-teste.log
if [ "$1" = "parar" ]; then setprop cripto.teste 0; echo "Serviços parados."; exit 0; fi
{
echo "=== cripto-teste $(date) ==="
setprop cripto.teste 1
sleep 8
echo "--- serviços (running = ok)"
for s in vendor.qseecomd qseecom-service vendor.keymint-default vendor.gatekeeper-1-0 servicemanager hwservicemanager keystore2; do
  printf "%-26s %s\n" "$s" "$(getprop init.svc.$s)"
done
echo "--- montagens (devem ser ro)"
grep -E " /mnt/vendor/(efs|persist) " /proc/mounts
echo "--- keymint registrado no servicemanager?"
service list 2>/dev/null | grep -iE "keymint|sharedsecret|secureclock" || echo "NÃO registrado"
echo "--- HALs HIDL (gatekeeper / qseecom)"
lshal 2>/dev/null | grep -iE "gatekeeper|qseecom" || echo "lshal indisponível ou nada encontrado"
echo "--- /dev/qseecom"
ls -la /dev/qseecom 2>&1
echo "--- kernel (qseecom / keymint / tz)"
dmesg | grep -iE "qseecom|keymint|keymaster|qsee|smcinvoke" | tail -n 40
echo "--- logcat (keymint / qseecom / gatekeeper)"
logcat -d 2>/dev/null | grep -iE "keymint|qseecom|gatekeeper|keystore|vold" | tail -n 60
} 2>&1 | tee $LOG
echo
echo "Relatório salvo em $LOG (adb pull $LOG)"
