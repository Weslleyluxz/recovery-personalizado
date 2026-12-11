# OrangeFox para o Galaxy A05s (SM-A057M), firmware DZK2 — versão final

Arquivo único: `OrangeFox_A05s_final.tar.md5` (Odin, campo **AP**; dentro: `recovery.img`).

- OrangeFox R12.0, em português (pt_BR padrão).
- Kernel, dtb e dtbo idênticos ao recovery original da DZK2; cabeçalho igual ao original (v2, Android 13.0.0, patch 2026-11).
- Toque Himax (hx83112f) e todos os módulos com o vermagic do kernel DZK2.
- Descriptografia da /data: keymint (V2), gatekeeper, qseecomd e qseecom do vendor DZK2, bibliotecas do VNDK v33 do próprio aparelho; EFS montada só para leitura para o keymint.
- SHA-256 do recovery.img: `bf8e261ecbfc236119d715b483ab94e960901f2e52c65a9ab9dbaa6666396f9b`
- SHA-256 do .tar.md5: `168ceb345915eab1924f486f978b12837fc51f3ba939868b2ef00bc662863564`

Ordem: copiar os arquivos para fora do celular → desbloquear o bootloader → Odin (AP = este arquivo, USERDATA = vbmeta_DZK2_desligado.tar, Auto Reboot desmarcado) → entrar direto no recovery → backup de EFS e Sec_EFS para fora do celular.
Nunca gravar efs nem bootloader. Se a senha não abrir os dados: tirar a senha da tela no Android e tentar de novo; se não abrir, mandar o /tmp/recovery.log.
