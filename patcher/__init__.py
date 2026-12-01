"""FrameworkForgePatcher modular package."""

ALL_FEATURES = (
    "pif",
    "keybox-vault",
    "flag-secure",
    "spoof-ui",
    "teesim",
    "boot-props",
    "notif-core",
    "powerkeeper",
    "notif-ui",
)

# Default presets are 100% Pure-JAR & Rootless (zero daemons, zero init.rc, zero SELinux CIL, zero bin/)
# Optional legacy/global features ('teesim', 'boot-props') remain selectable via --only / --with-teesim / --with-boot-props.
SPOOF_FEATURES = ("pif", "keybox-vault", "flag-secure", "spoof-ui")
NOTIF_FEATURES = ("notif-core", "powerkeeper", "notif-ui")
DEFAULT_BOTH_FEATURES = SPOOF_FEATURES + NOTIF_FEATURES
