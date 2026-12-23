@echo off
rem Rebuild the image and start the PcDetail containers (app + nginx).
rem Use after changing PHP code, composer.json or the Dockerfile.
rem For a normal start without rebuilding, use docker-start.bat.

cd /d "%~dp0"

docker info >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Docker is not running. Please start Docker Desktop and try again.
    pause
    exit /b 1
)

echo Building image and starting containers...
docker compose up -d --build
if errorlevel 1 (
    echo.
    echo [ERROR] Build or start failed. See the messages above.
    pause
    exit /b 1
)

echo.
docker compose ps
echo.
echo Ready: http://localhost:8080
start "" http://localhost:8080
pause
