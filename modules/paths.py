"""Shared path constants for the Deep-Live-Cam project."""

import os
import sys

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

if sys.platform == "darwin" and getattr(sys, "frozen", False):
    # Inside a .app, ROOT_DIR is part of the signed bundle and may be read-only,
    # and Finder starts the app with "/" as the working directory.
    DATA_DIR = os.path.join(
        os.path.expanduser("~"), "Library", "Application Support", "Deep-Live-Cam"
    )
    SETTINGS_PATH = os.path.join(DATA_DIR, "switch_states.json")
else:
    DATA_DIR = ROOT_DIR
    SETTINGS_PATH = "switch_states.json"

MODELS_DIR = os.path.join(DATA_DIR, "models")
