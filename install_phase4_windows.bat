@echo off
setlocal
cd /d "%~dp0"
echo ==============================================
echo URIA Phase 4 - Windows setup
echo ==============================================
py -3.11 --version >nul 2>&1
if errorlevel 1 (
  echo Python 3.11 was not found.
  echo Install Python 3.11 64-bit and enable the Python launcher.
  echo Download: https://www.python.org/downloads/
  pause
  exit /b 1
)
if not exist ".venv\Scripts\python.exe" (
  echo Creating project virtual environment...
  py -3.11 -m venv .venv
)
call ".venv\Scripts\activate.bat"
if errorlevel 1 (
  echo Could not activate .venv.
  pause
  exit /b 1
)
python -m pip install --upgrade pip
if errorlevel 1 goto failed
pip install -r requirements.txt
if errorlevel 1 goto failed
echo.
echo Dependencies installed.
echo Start URIA with: streamlit run app.py
echo.
pause
exit /b 0
:failed
echo.
echo Installation failed. Copy the error message, remove any secrets, and ask for help.
pause
exit /b 1
