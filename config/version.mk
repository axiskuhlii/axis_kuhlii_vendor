#
# SPDX-FileCopyrightText: 2026 Axis Kuhlii Project
# SPDX-License-Identifier: Apache-2.0
#

AXIS_KUHLII_VERSION_MAJOR := 17
AXIS_KUHLII_VERSION_MINOR := 0
AXIS_KUHLII_PLATFORM_VERSION := $(AXIS_KUHLII_VERSION_MAJOR).$(AXIS_KUHLII_VERSION_MINOR)
AXIS_KUHLII_BUILD_DATE ?= $(shell date -u +%Y%m%d)

# The channel describes the intended distribution. Offline signing sets key tags.
AXIS_KUHLII_BUILD_TYPE ?= UNOFFICIAL
ifneq ($(words $(AXIS_KUHLII_BUILD_TYPE)),1)
    $(error Expected one Axis Kuhlii build type)
endif
ifeq ($(filter OFFICIAL RELEASE NIGHTLY UNOFFICIAL,$(AXIS_KUHLII_BUILD_TYPE)),)
    $(error Unknown Axis Kuhlii build type)
endif
ifneq ($(AXIS_KUHLII_BUILD_TYPE),UNOFFICIAL)
    ifneq ($(TARGET_BUILD_VARIANT),user)
        $(error Public Axis Kuhlii channels require a user build)
    endif
endif

AXIS_KUHLII_DEVICE ?= $(patsubst axis_kuhlii_%,%,$(TARGET_PRODUCT))
AXIS_KUHLII_VERSION := $(AXIS_KUHLII_PLATFORM_VERSION)-$(AXIS_KUHLII_BUILD_DATE)-$(AXIS_KUHLII_BUILD_TYPE)-$(AXIS_KUHLII_DEVICE)
AXIS_KUHLII_DISPLAY_VERSION := $(AXIS_KUHLII_VERSION)

PRODUCT_PRODUCT_PROPERTIES += \
    ro.axis_kuhlii.version=$(AXIS_KUHLII_VERSION) \
    ro.axis_kuhlii.display.version=$(AXIS_KUHLII_DISPLAY_VERSION) \
    ro.axis_kuhlii.build.version=$(AXIS_KUHLII_PLATFORM_VERSION) \
    ro.axis_kuhlii.build.type=$(AXIS_KUHLII_BUILD_TYPE) \
    ro.axis_kuhlii.build.date=$(AXIS_KUHLII_BUILD_DATE) \
    ro.axis_kuhlii.device=$(AXIS_KUHLII_DEVICE)
