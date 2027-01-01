# PyInstaller config for the macOS app. Run it through build_dmg.sh.
import os
import runpy
from importlib.metadata import PackageNotFoundError

from PyInstaller.utils.hooks import collect_data_files, copy_metadata

ROOT = os.path.dirname(os.path.dirname(SPECPATH))
VERSION = runpy.run_path(os.path.join(ROOT, "modules", "metadata.py"))["version"]

datas = [(os.path.join(ROOT, "locales"), "locales")]
datas += collect_data_files("insightface")
# Some packages read their own version metadata when imported.
for package in ("albumentations", "albucore", "keras", "opennsfw2"):
    try:
        datas += copy_metadata(package)
    except PackageNotFoundError:
        pass

a = Analysis(
    [os.path.join(ROOT, "run.py")],
    pathex=[ROOT],
    datas=datas,
    # Loaded by name at runtime, so PyInstaller cannot discover them.
    hiddenimports=[
        "modules.processors.frame.face_swapper",
        "modules.processors.frame.face_enhancer",
        "modules.processors.frame.face_enhancer_gpen256",
        "modules.processors.frame.face_enhancer_gpen512",
    ],
    excludes=["tkinter"],
)
pyz = PYZ(a.pure)
exe = EXE(
    pyz,
    a.scripts,
    exclude_binaries=True,
    name="Deep-Live-Cam",
    console=False,
    upx=False,
)
coll = COLLECT(exe, a.binaries, a.datas, name="Deep-Live-Cam", upx=False)
app = BUNDLE(
    coll,
    name="Deep-Live-Cam.app",
    bundle_identifier="local.deep-live-cam",
    version=VERSION,
    info_plist={
        "NSCameraUsageDescription": "Deep-Live-Cam uses the camera for the live preview.",
        "NSCameraUseContinuityCameraDeviceType": True,
        "NSHighResolutionCapable": True,
    },
)
