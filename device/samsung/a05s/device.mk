LOCAL_PATH := device/samsung/a05s

# Partições dinâmicas (super) e fastbootd não existe na Samsung
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_SHIPPING_API_LEVEL := 33

# Saúde da bateria no recovery
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl.recovery \
    android.hardware.health@2.1-service

TARGET_RECOVERY_DEVICE_MODULES += libion
