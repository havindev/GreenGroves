@echo off
cd /d "%~dp0.."

echo ========================================
echo   Green Groves - Stopping Docker
echo ========================================
echo.

docker-compose stop

echo.
echo All services stopped!
echo To start again: docker-compose up -d
echo.
pause


