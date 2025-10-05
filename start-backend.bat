@echo off
echo ========================================
echo Starting Travel Platform - BACKEND
echo ========================================
echo.

cd /d "%~dp0backend"

echo Checking virtual environment...
if not exist "venv\" (
    echo Creating virtual environment...
    python -m venv venv
    echo Virtual environment created!
    echo.
)

echo Activating virtual environment...
call venv\Scripts\activate.bat

echo.
echo Installing/Updating dependencies...
pip install -r requirements.txt --quiet

echo.
echo Running database migrations...
python manage.py migrate

echo.
echo ========================================
echo Starting Django server...
echo Backend will be available at:
echo http://localhost:8000
echo Admin Panel: http://localhost:8000/admin
echo ========================================
echo.
echo Press Ctrl+C to stop the server
echo.

python manage.py runserver
