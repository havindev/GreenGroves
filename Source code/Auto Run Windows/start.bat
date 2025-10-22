@echo off
cd /d "%~dp0.."

echo ========================================
echo   Green Groves - Docker Setup
echo ========================================
echo.

echo [1/3] Starting Docker containers...
docker-compose up -d

echo.
echo [2/3] Waiting for services to be ready...
timeout /t 10 /nobreak >nul

echo.
echo [3/3] Opening browser...
start http://localhost:3000

echo.
echo ========================================
echo   Setup Complete!
echo ========================================
echo.
echo Frontend:      http://localhost:3000
echo Backend API:   http://localhost:8000/api
echo phpMyAdmin:    http://localhost:8084
echo.
echo To view logs:  docker-compose logs -f
echo To stop:       docker-compose stop
echo.
pause


