# Infinix X6820 / X6725_go - ums9230 (Unisoc T7250) - Android 16 / SDK 36
# Generated from YOUR stock vendor_boot_stock.img dump
DEVICE_PATH := device/infinix/X6725_go
ALLOW_MISSING_DEPENDENCIES := true
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic
TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_BOOTLOADER_BOARD_NAME := ums9230_X6725_go
TARGET_BOARD_PLATFORM := ums9230
TARGET_BOARD_PLATFORM_GPU := mali-g57
# A/B + Virtual A/B - recovery lives in vendor_boot, NOT recovery partition
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += boot vendor_boot system vendor product system_ext odm vendor_dlkm system_dlkm vbmeta vbmeta_system vbmeta_vendor
BOARD_USES_RECOVERY_AS_BOOT := false
BOARD_USES_VENDOR_BOOT := true
BOARD_BOOT_HEADER_VERSION := 4
BOARD_VENDOR_BOOT_HEADER_VERSION := 4
BOARD_PAGE_SIZE := 4096
BOARD_KERNEL_PAGESIZE := 4096
# From your dump: DTB 134120 bytes, RAMDISK 34679359 lz4_legacy, CMDLINE console=ttyS1,115200n8 bootconfig
BOARD_KERNEL_CMDLINE := console=ttyS1,115200n8 bootconfig
BOARD_INCLUDE_DTB_IN_BOOTIMAGE := false
BOARD_INCLUDE_DTB_IN_VENDOR_BOOT := true
# TWRP
TW_THEME := portrait_hdpi
TW_SCREEN_BLANK_ON_BOOT := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
BOARD_USES_METADATA_PARTITION := true
RECOVERY_SDCARD_ON_DATA := true
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TW_BRIGHTNESS_PATH := "/sys/class/backlight/sprd_backlight/brightness"
TW_DEFAULT_BRIGHTNESS := 120
TW_EXCLUDE_APEX := true
TW_EXCLUDE_PYTHON := true
# Touch drivers from your modules.load.recovery:
# novatek_nt36528_spi_ts, focaltech_ft8756_spi_ts, focaltech_ft8725_spi_ts, nvt_nt36xxx_spi_ts
# Display: sprd-drm, sprd-gsp
# Storage: sdhci-sprd-mod, mmc_hsq, mmc_swcq
