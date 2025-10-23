@echo off
setlocal ENABLEEXTENSIONS
chcp 65001 >NUL

REM === Ir a la raíz del proyecto ===
cd /d "%~dp0\.."

REM === Venv del RAÍZ (no en scripts) ===
set VENV=.venv

if not exist "%VENV%\Scripts\python.exe" (
  echo [INFO] Creando entorno virtual en %VENV%...
  py -3 -m venv "%VENV%" || (echo [ERROR] No se pudo crear el venv & exit /b 1)
  echo [INFO] Instalando dependencias...
  call "%VENV%\Scripts\python.exe" -m pip install --upgrade pip
  call "%VENV%\Scripts\pip.exe" install -r app\requirements.txt || (echo [ERROR] Fallo instalando requirements & exit /b 1)
)

echo [INFO] Lanzando OCR Facturas Desktop...
REM Lanza como paquete (evita 'attempted relative import...')
call "%VENV%\Scripts\python.exe" -m app.app.main %*
