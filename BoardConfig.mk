# Copyright (C) 2016 The CyanogenMod Project
# Copyright (C) 2017 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

#
# This file sets variables that control the way modules are built
# thorughout the system. It should not be used to conditionally
# disable makefiles (the proper mechanism to control what gets
# included in a build is to use PRODUCT_PACKAGES in a product
# definition file).
#

# inherit from msm8996-common
-include device/leeco/msm8996-common/BoardConfigCommon.mk

DEVICE_PATH := device/leeco/zl1

TARGET_SPECIFIC_HEADER_PATH += $(DEVICE_PATH)/include

# Assertions
TARGET_BOARD_INFO_FILE ?= $(DEVICE_PATH)/board-info.txt
TARGET_OTA_ASSERT_DEVICE := le_zl0,le_zl1,LEX720,LEX722,LEX727,zl0,zl1

# Kernel
# build/make does not read BOARD_KERNEL_TAGS_OFFSET / BOARD_RAMDISK_OFFSET, so
# feed them to mkbootimg explicitly. They match mkbootimg's defaults today, but
# only through this channel do they apply at all; if the kernel ever outgrows
# the 0x01000000 ramdisk point the image would silently overlap without this.
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_RAMDISK_OFFSET     := 0x01000000
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET) --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)

# zl1 config fragment on top of the LeEco common one from BoardConfigCommon.mk
TARGET_KERNEL_ADDITIONAL_CONFIG += vendor/leeco/leeco_zl1.conf

# Partitions
BOARD_USERDATAIMAGE_PARTITION_SIZE := 58134835200

# SELinux
BOARD_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
#BOARD_PLAT_PUBLIC_SEPOLICY_DIR += $(DEVICE_PATH)/sepolicy/public
BOARD_PLAT_PRIVATE_SEPOLICY_DIR += $(DEVICE_PATH)/sepolicy/private

# Shims
TARGET_LD_SHIM_LIBS := \
   /vendor/bin/gx_fpd|fakelogprint.so \
   /vendor/bin/gx_fpd|libshims_gxfpd.so \
   /vendor/lib64/hw/gxfingerprint5118m.default.so|fakelogprint.so \
   /vendor/lib64/hw/fingerprint.msm8996.so|fakelogprint.so

# Vendor properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# inherit from the proprietary version
-include vendor/leeco/zl1/BoardConfigVendor.mk
