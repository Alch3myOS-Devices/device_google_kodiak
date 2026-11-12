#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit some Alch3myOS stuff
$(call inherit-product, vendor/alch3my/config/common_full_phone.mk)

# Alch3myOS flags
WITH_GMS := true
ALCH3MY_BUILD_TYPE := OFFICIAL
IS_PIXEL := true
TARGET_HAS_UDFPS := true
TARGET_SUPPORTS_QUICK_TAP := true
TARGET_DOES_NOT_SUPPORT_GOOGLE_BATTERY := false
TARGET_DEVICE_HAS_SCONE := true
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_SUPPORTS_GFU := true

DEVICE_CODENAME := kodiak
DEVICE_PATH := device/google/kodiak
VENDOR_PATH := vendor/google/kodiak
IMAGES_PATH := vendor/google/kodiak-images
$(call inherit-product, $(DEVICE_PATH)/aosp_$(DEVICE_CODENAME).mk)

PRODUCT_NAME := alch3my_$(DEVICE_CODENAME)
PRODUCT_SYSTEM_BRAND := google
PRODUCT_SYSTEM_MANUFACTURER := Google
PRODUCT_SYSTEM_NAME := generic_system_google

TARGET_SCREEN_HEIGHT := 2404
TARGET_SCREEN_WIDTH := 1080

# Report the stock build these blobs come from; update it with the blobs.
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="kodiak-user 17 CD1A.261005.003 16262255 release-keys" \
    BuildFingerprint=google/kodiak/kodiak:17/CD1A.261005.003/16262255:user/release-keys \
    BuildSystemFingerprint=google/generic_system_google/generic:17/CD1A.261005.003/16262255:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME)

# The extracted blobs. This has to come after the inherits above, since it appends to
# PRODUCT_PACKAGES and PRODUCT_COPY_FILES.
$(call inherit-product, $(VENDOR_PATH)/$(DEVICE_CODENAME)-vendor.mk)
