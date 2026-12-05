# Axis Kuhlii Vendor (`vendor/axis_kuhlii`)

Core OS vendor configuration layer for **Axis Kuhlii OS** (Android 17 / `ak-17.0`, trunk-stable `cp2a`), mapped into the source tree at `vendor/axis_kuhlii`.

- **Branches:** `master` (default) and `ak-17.0` (Android 17 release branch, kept in sync with `master`)

---

## Usage in Device Product Makefiles

Device trees inherit `vendor/axis_kuhlii/config/common.mk` in `axis_kuhlii_<codename>.mk`:

```makefile
$(call inherit-product, vendor/axis_kuhlii/config/common.mk)

PRODUCT_NAME := axis_kuhlii_<codename>
```

---

## Layout

- `Android.bp`: Soong namespace declaration for `vendor/axis_kuhlii`.
- `config/common.mk`: Inherits upstream `vendor/lineage/config/common_full_phone.mk` and pulls in modular Axis Kuhlii makefiles.
- `config/version.mk`: Defines `ro.axis_kuhlii.version`, `ro.axis_kuhlii.display.version`, `ro.axis_kuhlii.build.version`, `ro.axis_kuhlii.build.type`, `ro.axis_kuhlii.build.date`, and `ro.axis_kuhlii.device` (safe `UNOFFICIAL` default).
- `config/branding.mk`: Sets core Axis Kuhlii identity properties (`ro.axis_kuhlii.brand`, `ro.axis_kuhlii.shortname`, `ro.axis_kuhlii.target.release`).
- `config/packages.mk`: Kept intentionally lean in Phase 2 to respect non-dynamic `/system` partition budgets (e.g., `4.3G` on `ginkgo`).
- `overlay/common/`: Reserved hook for Phase 5 RRO brand overlays and typography/wallpapers.

---

## License

All custom files in this repository are licensed under **Apache-2.0**.
