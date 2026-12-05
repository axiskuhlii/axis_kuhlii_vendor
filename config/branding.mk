#
# SPDX-FileCopyrightText: 2026 Axis Kuhlii Project
# SPDX-License-Identifier: Apache-2.0
#

# Phase 5 will define device/axis_kuhlii/sepolicy property_contexts before custom apps read ro.axis_kuhlii.* properties.
PRODUCT_PRODUCT_PROPERTIES += \
    ro.axis_kuhlii.brand=axis_kuhlii \
    ro.axis_kuhlii.shortname=AK \
    ro.axis_kuhlii.target.release=cp2a
