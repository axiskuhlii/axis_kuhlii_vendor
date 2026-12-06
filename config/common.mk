#
# SPDX-FileCopyrightText: 2026 Axis Kuhlii Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit upstream LineageOS full phone configuration (Android 17 / lineage-24.0)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Axis Kuhlii modular vendor layers
$(call inherit-product, vendor/axis_kuhlii/config/version.mk)
$(call inherit-product, vendor/axis_kuhlii/config/branding.mk)
$(call inherit-product, vendor/axis_kuhlii/config/packages.mk)

# Register Soong namespace, theme overlay, and SELinux property rules
PRODUCT_SOONG_NAMESPACES += \
    vendor/axis_kuhlii

PRODUCT_PACKAGES += \
    AxisKuhliiThemeOverlay

SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    vendor/axis_kuhlii/sepolicy/common
