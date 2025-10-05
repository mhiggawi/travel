@echo off
echo ========================================
echo Create Admin User
echo ========================================
echo.

cd /d "%~dp0backend"

call venv\Scripts\activate.bat

echo.
echo Creating superuser...
echo You will be asked for:
echo - Username
echo - Email
echo - Password (type it twice)
echo.

python manage.py createsuperuser

echo.
echo Admin user created successfully!
echo.
echo You can now login at: http://localhost:8000/admin
echo.
pause
