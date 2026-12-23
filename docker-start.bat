@echo off
rem Start the PcDetail containers (app + nginx) WITHOUT rebuilding the image.
rem Use docker-up.bat instead after changing PHP code, composer.json or the Dockerfile.

cd /d "%~dp0"

docker info >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Docker is not running. Please start Docker Desktop and try again.
    pause
    exit /b 1
)

docker image inspect pcdetail-app >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Image pcdetail-app not found. Run docker-up.bat first to build it.
    pause
    exit /b 1
)

echo Starting containers...
docker compose up -d --no-build
if errorlevel 1 (
    echo.
    echo [ERROR] Start failed. See the messages above.
    pause
    exit /b 1
)

echo.
docker compose ps
echo.
echo Ready: http://localhost:8080
start "" http://localhost:8080
pause
