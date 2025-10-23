@echo off
setlocal
pushd "%~dp0"
cd ..

echo [INFO] Project root: %CD%
python -c "import sys,os; print(sys.version); print('CWD:', os.getcwd())"

echo [INFO] Instalando requests (si hace falta)...
python -m pip install --upgrade pip requests

echo [INFO] Ejecutando prueba de pasarela...
python -m app.tools.test_upsert

popd
