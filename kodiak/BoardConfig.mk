#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# kodiak (Pixel 11 Pro XL); the shared family config is in device/google/malibu.

TARGET_BOARD_INFO_FILE := $(DEVICE_PATH)/board-info.txt
TARGET_BOOTLOADER_BOARD_NAME := kodiak
TARGET_SCREEN_DENSITY := 420

MALIBU_KERNEL_DIR := device/google/kodiak-kernels/6.12

include device/google/malibu/BoardConfig-common.mk

include $(VENDOR_PATH)/BoardConfigVendor.mk

# Prebuilt stock vendor, vendor_dlkm, system_dlkm, dtbo, and boot images
-include vendor/google/kodiak-images/BoardConfigImages.mk

# Espada kernel (vendor/alch3my/tools/espada-kernel.sh): a boot + vendor_kernel_boot pair in
# vendor/google/espada-kernel/kodiak, used together or not at all. The generated
# vendor/google/kodiak-images/Android.mk swaps in its vendor_kernel_boot; this takes its boot.
ESPADA_KERNEL_DIR := vendor/google/espada-kernel/$(TARGET_BOOTLOADER_BOARD_NAME)
ifneq ($(wildcard $(ESPADA_KERNEL_DIR)/boot.img $(ESPADA_KERNEL_DIR)/vendor_kernel_boot.img),)
ifneq ($(words $(wildcard $(ESPADA_KERNEL_DIR)/boot.img $(ESPADA_KERNEL_DIR)/vendor_kernel_boot.img)),2)
$(error $(ESPADA_KERNEL_DIR) holds only half of the Espada pair: reinstall it with vendor/alch3my/tools/espada-kernel.sh, or remove it)
endif
ifeq ($(shell grep -qs espada-kernel vendor/google/$(TARGET_BOOTLOADER_BOARD_NAME)-images/Android.mk && echo y),)
$(error vendor/google/$(TARGET_BOOTLOADER_BOARD_NAME)-images/Android.mk would keep the stock vendor_kernel_boot under Espada's kernel: run vendor/alch3my/tools/espada-kernel.sh install again, or extract the images again)
endif
BOARD_PREBUILT_BOOTIMAGE := $(ESPADA_KERNEL_DIR)/boot.img
endif
