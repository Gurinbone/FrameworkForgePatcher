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

# Default presets are 100% Pure-JAR & Rootless (best for non-RKP / KeyMint <= 2 devices, first_api_level <= 32)
# Native stack features ('teesim', 'boot-props') are enabled via --native (alias --legacy), --with-teesim, --with-boot-props, or --only
# and are required for Play Protect Certified on modern RKP / StrongBox / KeyMint 3+ devices (first_api_level >= 33).
SPOOF_FEATURES = ("pif", "keybox-vault", "flag-secure", "spoof-ui")
NOTIF_FEATURES = ("notif-core", "powerkeeper", "notif-ui")
DEFAULT_BOTH_FEATURES = SPOOF_FEATURES + NOTIF_FEATURES
