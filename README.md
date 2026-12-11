# OrangeFox para o Galaxy A05s (SM-A057M)

Árvore do aparelho em `device/samsung/a05s`, feita a partir do `recovery.img` original da firmware **DZK2**
(gerada pelo twrpdtgen e corrigida à mão). Compila no GitHub Actions (`.github/workflows/orangefox.yml`).

## O que tem
- Kernel, dtb e dtbo originais da DZK2 (`prebuilt/`).
- Os 292 módulos do recovery original (vídeo, carga, USB) em `recovery/root/lib/modules`.
- **Toque Himax HX83112F**: o recovery da Samsung não tem toque. Foram acrescentados `hx83112f.ko` e as
  dependências que faltavam (`lct_tp`, `cmd`, `tp_info`, `mbhc_dlkm`), tirados do `vendor_dlkm` do celular,
  e o firmware dos painéis BOE e TXD.
- fstab corrigido: `/efs` = partição `efs` (o gerador apontava para `sec_efs`), `sec_efs`, `persist`, modem,
  `super` e as partições de imagem, todas com backup.

## O que ainda não tem
- **Descriptografia da /data** (Android 15 + Samsung + keymint no TrustZone). O recovery abre sem ler a
  memória interna; use cartão SD ou OTG para backups.

## Como gravar (depois de desbloquear o bootloader)
1. Backup da `efs` e `sec_efs` assim que o recovery abrir.
2. Odin: AP = `OrangeFox_A05s_recovery.tar.md5`, USERDATA = `vbmeta_DZK2_desligado.tar`. Desmarque "Auto Reboot".
3. Saia do modo download direto para o recovery (Volume + e Lateral), senão a Samsung troca o recovery pelo original.
4. Se der errado: grave o `recovery.img` original pelo Odin.

## Versão 2 (branch `v2-cripto`): descriptografia da /data
Os 4 serviços que conversam com o chip de segurança (keymint, gatekeeper, qseecomd, qseecom) e 20 bibliotecas
foram tirados da `vendor` da firmware DZK2 (super.img do AP), porque o Android não deixa lê-los sem root.
Ficam em `recovery/root/vendor`, com `init.recovery.cripto.rc` subindo os serviços e o `TW_INCLUDE_CRYPTO` ligado.
Ainda não testado no aparelho: se o OrangeFox pedir a senha e não abrir a /data, o log do recovery mostra qual serviço falhou.
