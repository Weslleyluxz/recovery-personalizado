# Variáveis do OrangeFox para o Galaxy A05s
export FOX_MAINTAINER_PATCH_VERSION="1"
export FOX_BUILD_TYPE="Unofficial"
export OF_MAINTAINER="weslleyluxz"
export FOX_TARGET_DEVICES="a05s,a05sub"
export TARGET_DEVICE_ALT="a05s,a05sub"
export OF_SCREEN_H=2400
export OF_STATUS_H=100
export OF_STATUS_INDENT_LEFT=48
export OF_STATUS_INDENT_RIGHT=48
export OF_HIDE_NOTCH=1
export OF_CLOCK_POS=1
export OF_ALLOW_DISABLE_NAVBAR=0
export OF_USE_GREEN_LED=0
export FOX_USE_BASH_SHELL=1
export FOX_ASH_IS_BASH=1
export FOX_USE_NANO_EDITOR=1
export FOX_USE_TAR_BINARY=1
export FOX_USE_SED_BINARY=1
export FOX_USE_XZ_UTILS=1
export FOX_DELETE_AROMAFM=1
export OF_ENABLE_LPTOOLS=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_FORCE_PREBUILT_KERNEL=1
export OF_PATCH_AVB20=1
# v3: não tenta descriptografar a /data ao abrir. A v2 tentava e travou na logo da Samsung;
# a wiki do OrangeFox: "prevents hanging at the Fox logo or Redmi/Mi logo".
# A cadeia de criptografia continua no recovery para teste manual (cripto-teste.sh).
export OF_SKIP_FBE_DECRYPTION=1
export OF_DEFAULT_KEYMASTER_VERSION=4.1
export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"
export FOX_RECOVERY_BOOT_PARTITION="/dev/block/by-name/boot"
# Samsung: sem modo fastboot, botão de "Download" no lugar
export OF_NO_SAMSUNG_SPECIAL=0
export OF_SUPPORT_ALL_BLOCK_OTA_UPDATES=0
export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
export FOX_ENABLE_APP_MANAGER=1
export OF_FL_PATH1="/sys/class/leds/torch-light0"
