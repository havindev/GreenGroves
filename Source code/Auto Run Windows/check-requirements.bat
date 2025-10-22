@echo off
cd /d "%~dp0.."

echo ========================================
echo   Checking System Requirements
echo ========================================
echo.

echo [1] Checking Docker...
docker --version >nul 2>&1
if %errorlevel% equ 0 (
    docker --version
    echo [OK] Docker is installed
) else (
    echo [ERROR] Docker not found! Please install Docker Desktop.
    echo Download: https://www.docker.com/products/docker-desktop
)
echo.

echo [2] Checking Docker Compose...
docker-compose --version >nul 2>&1
if %errorlevel% equ 0 (
    docker-compose --version
    echo [OK] Docker Compose is installed
) else (
    echo [ERROR] Docker Compose not found!
)
echo.

echo [3] Checking if Docker is running...
docker ps >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Docker is running
) else (
    echo [WARNING] Docker is not running! Please start Docker Desktop.
)
echo.

echo ========================================
echo   Ports Check
echo ========================================
echo.
echo Checking if required ports are available...
netstat -ano | findstr ":3000 :8000 :8084 :3306" >nul 2>&1
if %errorlevel% equ 0 (
    echo [WARNING] Some ports might be in use:
    netstat -ano | findstr ":3000 :8000 :8084 :3306"
    echo.
    echo You may need to stop other services or change ports in docker-compose.yml
) else (
    echo [OK] All ports are available
)
echo.

echo ========================================
echo   Summary
echo ========================================
echo.
echo If all checks passed, you can run:
echo   start.bat        - To start the application
echo   docker-compose up -d  - Manual start
echo.
pause


