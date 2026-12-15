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
- `config/version.mk`: Defines `ro.axis_kuhlii.version`, `ro.axis_kuhlii.display.version`, `ro.axis_kuhlii.build.version`, `ro.axis_kuhlii.build.type`, `ro.axis_kuhlii.build.date`, and `ro.axis_kuhlii.device` (default `UNOFFICIAL`). Public channels require the `user` variant. The channel alone conveys no signature verification.
- `config/branding.mk`: Sets `ro.axis_kuhlii.*` metadata properties, selects `bootanimation.zip` via the upstream prebuilt hook, and packages default wallpapers and `Josefin Sans` / `Inter` OFL-1.1 fonts.
- `config/packages.mk`: Enrolls curated companion system packages (`KuhliiSettings`, `KuhliiUpdater`).
- `overlay/common/`: Brand RRO layer (`AxisKuhliiThemeOverlay`) applying `#1E4D3B` / `#C8A45D` palette tokens and font families.
- `prebuilt/`: Uncompressed OLED `bootanimation.zip`, optimized mobile wallpapers, and bundled OFL-1.1 fonts with upstream `OFL-*.txt` notices.
- `sepolicy/common/`: Strict `enforcing`-compatible `axis_kuhlii_prop` rules (`system_public_prop`).

---

## License

All custom files in this repository are licensed under **Apache-2.0**.
