# Infinix X6820 (ums9230_X6725_go) - TWRP Port Kit
# From YOUR stock vendor_boot_stock.img (Android 16, SDK 36, slot _a)

## What your dump proved
- androidboot.hardware=ums9230_X6725_go (bootconfig.txt) - NOT X6725 standalone, this is the _go variant
- Model prop = Infinix X6820, Android 16, SDK 36, slot _a
- vendor_boot HEADER_VER 4, PAGESIZE 4096, RAMDISK 34,679,359 bytes lz4_legacy, DTB 134,120 bytes
- Recovery is NOT a separate partition - it lives inside vendor_boot ramdisk (first_stage_ramdisk + init.recovery.common.rc)
- A/B + Dynamic Partitions: system/vendor/product/system_ext/odm/vendor_dlkm/system_dlkm in super, erofs, first_stage_mount
- Metadata: /metadata f2fs/ext4, tranfs ext4, vbmeta_system etc.
- Touch: novatek_nt36528, focaltech_ft8756/ft8725, nvt_nt36xxx (all in modules.load.recovery)
- Display: sprd-drm + sprd-gsp, Storage: sdhci-sprd-mod

## What is in this pack
- fstab.ums9230_X6725_go - your exact fstab (use as recovery.fstab base)
- modules.load.recovery - exact kernel modules TWRP must load
- dtb.img - your stock DTB (134KB)
- bootconfig.txt - your stock bootconfig
- BoardConfig.mk - ready to drop into device/infinix/X6820

## How to build (needs PC / Linux, cannot be built in Termux)
1. Sync TWRP 3.7+ for Android 16 (minimal manifest, branch twrp-12.1 or newer with Android 16 patches)
2. Copy this folder to device/infinix/X6820
3. Use a prebuilt kernel from your boot_stock.img (extract kernel from boot, NOT vendor_boot) - kernel lives in boot.img on this device
4. lunch twrp_X6820-eng && mka vendorbootimage - this builds vendor_boot.img with TWRP ramdisk
5. TEST ONLY, NEVER FLASH FIRST: fastboot boot vendor_boot_twrp.img
6. If touch works + decrypt works, then: fastboot flash vendor_boot_a vendor_boot_twrp.img AND vendor_boot_b (keep stock backup!)

## SAFETY
- Keep vendor_boot_stock.img + boot_stock.img backups (you already have them)
- Always test with `fastboot boot` first. If TWRP fails to boot, just reboot - stock returns.
- Do NOT flash a TWRP built for X6532 / Smart 9 / X6725 non-go - hardware string must be ums9230_X6725_go or first_stage will pick wrong fstab.
- Do NOT flash vbmeta with --disable-verity unless you know what you're doing - AxionOS GSI already boots with your current vbmeta.

## If you don't want to compile
Use this pack + an existing ums9230 TWRP builder (OrangeFox Builder / TWRP Builder) - upload BoardConfig + fstab + dtb there, they compile it. Or ask in XDA / Telegram for ums9230_X6725_go port and check its bootconfig matches yours.
