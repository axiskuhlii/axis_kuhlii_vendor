# Axis Kuhlii SELinux Common Policy

All device and platform integrations must remain strictly in SELinux `enforcing` mode.

## Rules
- `ro.axis_kuhlii.*` read-only metadata properties are labeled under `axis_kuhlii_prop` (`system_public_prop`) so `KuhliiSettings` and `KuhliiUpdater` can read build/brand/device metadata without policy violations or `permissive` relaxations.
- No broad `untrusted_app` overrides or wildcard property grants are allowed.
