LOCAL_PATH := device/samsung/a05s

# Partições dinâmicas (super) e fastbootd não existe na Samsung
PRODUCT_USE_DYNAMIC_PARTITIONS := true
# v4 (base 14.1): mesmo nível do aparelho (Android 13 / SDK 33)
PRODUCT_SHIPPING_API_LEVEL := 33

# v4: sem o HAL de saúde HIDL 2.1 e sem libion (não existem na base 14.1)
