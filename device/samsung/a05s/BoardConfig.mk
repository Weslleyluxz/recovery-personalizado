# Galaxy A05s (SM-A057M), Snapdragon 680 (bengal), recovery com cabeçalho v2.
# Base: árvore gerada pelo twrpdtgen a partir do recovery.img original da DZK2, corrigida à mão.
DEVICE_PATH := device/samsung/a05s
ALLOW_MISSING_DEPENDENCIES := true
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# Arquitetura
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := kryo
TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_BOARD_SUFFIX := _64
TARGET_USES_64_BIT_BINDER := true

# Plataforma
TARGET_BOOTLOADER_BOARD_NAME := bengal
TARGET_BOARD_PLATFORM := bengal
TARGET_NO_BOOTLOADER := true
TARGET_USES_UEFI := true
QCOM_BOARD_PLATFORMS += bengal

# Kernel (o original da DZK2: 5.15.194-android13-8)
BOARD_BOOTIMG_HEADER_VERSION := 2
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_RAMDISK_OFFSET := 0x02000000
BOARD_KERNEL_TAGS_OFFSET := 0x01e00000
# v4: sem o video=vfb (framebuffer virtual da Samsung). A v3 pode ter desenhado nele em vez da tela real.
BOARD_KERNEL_CMDLINE := firmware_class.path=/vendor/firmware_mnt/image printk.devkmsg=on bootconfig androidboot.hardware=qcom androidboot.memcg=1 androidboot.load_modules_parallel=true androidboot.usbcontroller=4e00000.dwc3 loop.max_part=7
BOARD_KERNEL_IMAGE_NAME := Image
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img
BOARD_INCLUDE_RECOVERY_DTBO := true
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOTIMG_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)
BOARD_RAMDISK_USE_LZ4 := true

# Partições
BOARD_FLASH_BLOCK_SIZE := 262144
BOARD_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 100663296
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
BOARD_SYSTEMIMAGE_PARTITION_TYPE := erofs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := erofs
TARGET_COPY_OUT_VENDOR := vendor
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_USES_METADATA_PARTITION := true

# Partições dinâmicas (super). Valores lidos no aparelho com lpdump (DZK2): super de 9017753600 bytes,
# grupo qti_dynamic_partitions com máximo de 9013559296 (o resto é a área de metadados).
BOARD_SUPER_PARTITION_SIZE := 9017753600
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 9013559296
# system_dlkm fica só no fstab (como na v3)
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := system vendor product system_ext odm vendor_dlkm

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TARGET_RECOVERY_QCOM_RTC_FIX := true
TARGET_USES_MKE2FS := true

# Segurança e anti-rollback
# Igual ao recovery original da DZK2 (Android 13.0.0, patch 2026-11): com 2099 o chip de segurança
# poderia "atualizar" as chaves dos dados ao descriptografar, e o Android (patch 2026-11) não abriria mais.
PLATFORM_SECURITY_PATCH := 2026-11-05
VENDOR_SECURITY_PATCH := 2026-11-05
BOOT_SECURITY_PATCH := 2026-11-05
BOARD_MKBOOTIMG_ARGS += --os_version 13.0.0 --os_patch_level 2026-11-05
PLATFORM_VERSION := 99.87.36
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)

# AVB: grave junto o vbmeta desligado (flags 3) pelo Odin
BOARD_AVB_ENABLE := true
BOARD_AVB_RECOVERY_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_RECOVERY_ALGORITHM := SHA256_RSA4096
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := 1
BOARD_AVB_RECOVERY_ROLLBACK_INDEX_LOCATION := 1

# Tela 1080x2400
TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_DENSITY := 450
TW_THEME := portrait_hdpi
TW_BRIGHTNESS_PATH := "/sys/class/backlight/panel0-backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 160
TW_FRAMERATE := 60

# TWRP / OrangeFox
# v4c: sem os idiomas extras (fonte chinesa wqy de 5 MB + zh/es/hu). O pt_BR fica (não está no pacote extra).
TW_EXTRA_LANGUAGES := false
TW_DEFAULT_LANGUAGE := pt_BR
TW_USE_TOOLBOX := true
TW_INCLUDE_REPACKTOOLS := false
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_LPDUMP := true
TW_INCLUDE_LPTOOLS := false
TW_INCLUDE_NTFS_3G := false
TW_INCLUDE_FUSE_EXFAT := false
TW_EXCLUDE_APEX := true
TW_HAS_DOWNLOAD_MODE := true
TW_NO_REBOOT_BOOTLOADER := true
TW_NO_SCREEN_BLANK := true
TW_SCREEN_BLANK_ON_BOOT := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_BACKUP_EXCLUSIONS := /data/fonts
TW_CUSTOM_CPU_TEMP_PATH := "/sys/class/thermal/thermal_zone0/temp"
TW_BATTERY_SYSFS_WAIT_SECONDS := 6
TW_USE_SAMSUNG_HAPTICS := false
RECOVERY_SDCARD_ON_DATA := true
TARGET_USES_LOGD := true
TWRP_INCLUDE_LOGCAT := true

# v4: modules.load.recovery idêntico ao do recovery original (292 módulos).
# O toque Himax (hx83112f + 4 dependências) é carregado DEPOIS da interface, em segundo plano,
# pelo tp-load.sh (init.recovery.samsung.rc): se ele travar, a tela e o ADB já estão no ar.

# Criptografia. v3: o código de descriptografia fica no recovery, mas o OrangeFox não tenta abrir a /data
# ao ligar (OF_SKIP_FBE_DECRYPTION=1 no vendorsetup.sh) e os serviços do TrustZone só sobem com cripto-teste.sh.
# A v2 tentava ao ligar e travou na logo da Samsung.
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
TW_USE_FSCRYPT_POLICY := 2
BOARD_USES_QCOM_FBE_DECRYPTION := true
BOARD_USES_METADATA_PARTITION := true
TW_PREPARE_DATA_MEDIA_EARLY := true
# Serviços tirados do vendor da DZK2 (super.img do AP): keymint, gatekeeper, qseecomd, qseecom
