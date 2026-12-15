#
# SPDX-FileCopyrightText: 2026 Axis Kuhlii Project
# SPDX-License-Identifier: Apache-2.0
#

# Public read-only Axis Kuhlii brand metadata (labeled via sepolicy/common/property_contexts)
PRODUCT_PRODUCT_PROPERTIES += \
    ro.axis_kuhlii.brand=axis_kuhlii \
    ro.axis_kuhlii.shortname=AK \
    ro.axis_kuhlii.target.release=cp2a

# Route custom OLED bootanimation via Lineage Soong prebuilt hook (avoids PRODUCT_COPY_FILES conflict)
$(call soong_config_set,lineage_bootanimation,prebuilt_file,vendor/axis_kuhlii/prebuilt/bootanimation/bootanimation.zip)

# Wallpapers and OFL-1.1 brand fonts
PRODUCT_COPY_FILES += \
    vendor/axis_kuhlii/prebuilt/wallpapers/axis_kuhlii_wallpaper_dark.png:$(TARGET_COPY_OUT_PRODUCT)/media/wallpapers/axis_kuhlii_wallpaper_dark.png \
    vendor/axis_kuhlii/prebuilt/wallpapers/axis_kuhlii_wallpaper_light.png:$(TARGET_COPY_OUT_PRODUCT)/media/wallpapers/axis_kuhlii_wallpaper_light.png \
    vendor/axis_kuhlii/prebuilt/fonts/JosefinSans-Variable.ttf:$(TARGET_COPY_OUT_PRODUCT)/fonts/JosefinSans-Variable.ttf \
    vendor/axis_kuhlii/prebuilt/fonts/Inter-Variable.ttf:$(TARGET_COPY_OUT_PRODUCT)/fonts/Inter-Variable.ttf \
    vendor/axis_kuhlii/prebuilt/fonts/OFL-JosefinSans.txt:$(TARGET_COPY_OUT_PRODUCT)/etc/fonts/OFL-JosefinSans.txt \
    vendor/axis_kuhlii/prebuilt/fonts/OFL-Inter.txt:$(TARGET_COPY_OUT_PRODUCT)/etc/fonts/OFL-Inter.txt \
    vendor/axis_kuhlii/prebuilt/fonts/fonts_axis_kuhlii.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/fonts_axis_kuhlii.xml
