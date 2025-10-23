scripts/build_exe.bat
@echo off
setlocal
pushd "%~dp0"
cd ..

echo [BUILD] Limpieza de build/dist...
if exist build rmdir /s /q build
if exist dist rmdir /s /q dist

echo [BUILD] Verificando PyInstaller...
python -m pip install --upgrade pip pyinstaller

echo [BUILD] Generando .exe (one-folder)...
python -m PyInstaller packaging\ocrdesktop.spec

if errorlevel 1 (
  echo [ERROR] PyInstaller fallo.
  popd
  exit /b 1
)

echo [BUILD] Post-copia de recursos opcionales...
REM Directorios runtime utiles en la distribucion
mkdir "dist\OCRDesktop\logs" 2>nul
mkdir "dist\OCRDesktop\sessions" 2>nul

REM Si quieres copiar gateway.json.example en lugar de tu gateway.json real, descomenta:
REM copy /Y app\data\gateway.json.example dist\OCRDesktop\app\data\gateway.json >nul

echo [OK] Build completado: dist\OCRDesktop\OCRDesktop.exe
popd
