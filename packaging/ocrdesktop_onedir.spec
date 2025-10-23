# -*- mode: python ; coding: utf-8 -*-

import os
from PyInstaller.utils.hooks import collect_all

proj_root = os.path.abspath(os.getcwd())
entry_script = os.path.join(proj_root, "launch.py")  # usamos el lanzador para evitar imports relativos rotos

pkgs = ["PyQt5", "PIL", "cv2", "certifi", "openpyxl", "mysql.connector"]
datas, binaries, hiddenimports = [], [], []

for p in pkgs:
    try:
        da, bi, hi = collect_all(p)
        datas += da; binaries += bi; hiddenimports += hi
    except Exception:
        pass

# Recursos propios
ui_dir = os.path.join(proj_root, "app", "app", "ui")
if os.path.isdir(ui_dir):
    datas.append((ui_dir, "app/app/ui"))

data_dir = os.path.join(proj_root, "app", "data")
if os.path.isdir(data_dir):
    datas.append((data_dir, "app/data"))

icon_path = os.path.join(proj_root, "app", "app", "ui", "icon.ico")
icon_exists = os.path.exists(icon_path)

block_cipher = None

a = Analysis(
    [entry_script],
    pathex=[proj_root],
    binaries=binaries,
    datas=datas,
    hiddenimports=list(set(hiddenimports + [
        "PyQt5.QtNetwork", "PyQt5.QtPrintSupport", "PyQt5.QtSvg",
        "mysql", "mysql.connector",
    ])),
    hookspath=[],
    runtime_hooks=[],
    excludes=[],
    noarchive=False,
)

pyz = PYZ(a.pure, a.zipped_data, cipher=block_cipher)

exe = EXE(
    pyz,
    a.scripts,
    [],
    exclude_binaries=True,
    name='OCRDesktop',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=False,
    console=False,
    icon=icon_path if icon_exists else None,
)

coll = COLLECT(
    exe,
    a.binaries,
    a.zipfiles,
    a.datas,
    strip=False,
    upx=False,
    upx_exclude=[],
    name='OCRDesktop'
)
