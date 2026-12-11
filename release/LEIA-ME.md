# OrangeFox para o Galaxy A05s (SM-A057M), firmware DZK2

- `OrangeFox_A05s_recovery.tar.md5`: para o Odin, no campo **AP**. Dentro dele: `recovery.img`.
- Kernel: o original da DZK2 (`5.15.194-android13-8-31192385-abA057MUBSHDZK2`), com os módulos do toque Himax (hx83112f).
- SHA-256 do recovery.img: `3138ec52d70af8bed34d52a16c0518cab17de18f86ff9a86456c1ac7c36bf283`
- Versão 1: sem descriptografia (os dados aparecem criptografados; a v2 vai pedir a senha).

Antes de gravar: bootloader desbloqueado (isso apaga o celular) e vbmeta desligado.
Primeira coisa no recovery: backup de **EFS** e **Sec_EFS**, e copiar para fora do celular.
Nunca gravar efs nem bootloader.

## Versão 2 (branch v2-cripto)
- `OrangeFox_A05s_v2_cripto.tar.md5`: igual à v1, mais a descriptografia da /data (keymint, gatekeeper, qseecomd e qseecom tirados do vendor da DZK2; keydirectory=/metadata/vold/metadata_encryption).
- SHA-256 do recovery.img: `0a50f68fd4acebc20007a08b150715437cc1145a13307098d9401144ac541f27`
- Se não abrir os dados: tirar a senha da tela no Android e tentar de novo; se ainda falhar, usar a v1 e mandar o /tmp/recovery.log.
