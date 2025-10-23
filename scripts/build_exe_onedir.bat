@echo off
setlocal
pushd "%~dp0"
cd ..

set DIST_MAIN=dist\OCRDesktop
set DIST_TMP=dist_tmp

echo [BUILD] Asegurando dependencias minimas...
python -m pip install --upgrade pip pyinstaller mysql-connector-python

if not exist "%DIST_MAIN%" (
  echo [BUILD] No existe %DIST_MAIN%. Hacemos build completo ONEDIR...
  if exist build rmdir /s /q build
  if exist dist rmdir /s /q dist
  python -m PyInstaller packaging\ocrdesktop_onedir.spec
  if errorlevel 1 (
    echo [ERROR] Fallo en PyInstaller.
    popd & exit /b 1
  )
  echo [OK] Portable listo en %DIST_MAIN%
  popd & exit /b 0
)

echo [BUILD] Build incremental (no tocar _internal)...
if exist "%DIST_TMP%" rmdir /s /q "%DIST_TMP%"

python -m PyInstaller packaging\ocrdesktop_onedir.spec --distpath "%DIST_TMP%" --workpath build_tmp
if errorlevel 1 (
  echo [ERROR] Fallo en PyInstaller.
  if exist build_tmp rmdir /s /q build_tmp
  if exist "%DIST_TMP%" rmdir /s /q "%DIST_TMP%"
  popd & exit /b 1
)

echo [COPY] Sustituyendo solo el ejecutable...
copy /Y "%DIST_TMP%\OCRDesktop\OCRDesktop.exe" "%DIST_MAIN%\OCRDesktop.exe" >nul

echo [CLEAN] Limpiando temporales...
if exist build_tmp rmdir /s /q build_tmp
if exist "%DIST_TMP%" rmdir /s /q "%DIST_TMP%"

echo [OK] Ejecutable actualizado en %DIST_MAIN%\OCRDesktop.exe (se mantiene _internal)
popd
