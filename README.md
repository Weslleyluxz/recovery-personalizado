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

## Versão 3 (branch `v3`): abrir com certeza primeiro
A v2 foi gravada no aparelho e **travou na logo da Samsung** (o recovery nem desenhou a tela). A wiki do
OrangeFox liga esse sintoma à descriptografia ("stuck on the logo (indicating a decryption problem)").
Mudanças da v3 em relação à v2:
- `OF_SKIP_FBE_DECRYPTION=1`: o OrangeFox não tenta abrir a /data ao ligar.
- Os serviços do TrustZone (qseecomd, qseecom, keymint, gatekeeper) ficam no recovery, mas `disabled`:
  só sobem com `cripto-teste.sh` (adb shell ou terminal do OrangeFox), que mostra se cada um subiu, se o
  keymint registrou e o que o kernel e o logcat disseram. Relatório em `/tmp/cripto-teste.log`.
- O `keymint-service.rc` não escreve mais na `efs` (as linhas de `mkdir`/`restorecon`/`chown` em
  `/mnt/vendor/efs/DAK` saíram). `persist` e `efs` só são montadas, somente leitura, durante o teste.
- `super` com os valores reais do aparelho (lpdump): 9017753600 bytes, grupo `qti_dynamic_partitions`.
- Saída da compilação no branch `orangefox-saida-v3`.

Depois que a v3 abrir: rodar `cripto-teste.sh`. Se a cadeia subir inteira, a v4 tira o
`OF_SKIP_FBE_DECRYPTION`; se não, o relatório mostra qual serviço falhou.

**Atenção ao testar:** grave pelo Odin com "Auto Reboot" desmarcado e entre direto no recovery. Tenha o
`recovery.img` original da DZK2 num `.tar` no PC: se travar, o celular insiste em voltar para o recovery e
só sai gravando o original pelo modo Download.
