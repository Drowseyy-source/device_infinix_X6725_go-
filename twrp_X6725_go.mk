$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

PRODUCT_DEVICE := X6725_go
PRODUCT_NAME := twrp_X6725_go
PRODUCT_BRAND := Infinix
PRODUCT_MODEL := Infinix X6725_go
PRODUCT_MANUFACTURER := INFINIX
PRODUCT_GMS_CLIENTID_BASE := android-transsion

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/fstab.ums9230_X6725_go:$(TARGET_COPY_OUT_RECOVERY)/root/first_stage_ramdisk/fstab.ums9230_X6725_go \
    $(LOCAL_PATH)/modules.load.recovery:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/lib/modules/modules.load.recovery
