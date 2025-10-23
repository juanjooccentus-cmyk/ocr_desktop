@echo off
setlocal
pushd "%~dp0"
cd ..

echo [BUILD] Limpieza build/dist...
if exist build rmdir /s /q build
if exist dist rmdir /s /q dist

echo [BUILD] Asegurando PyInstaller...
python -m pip install --upgrade pip pyinstaller

echo [BUILD] Compilando one-file (.exe único)...
python -m PyInstaller packaging\ocrdesktop_onefile.spec

if errorlevel 1 (
  echo [ERROR] Fallo en PyInstaller.
  popd
  exit /b 1
)

echo [OK] Generado: dist\OCRDesktop.exe
popd
