@echo off
cd /d "%~dp0"
where java >nul 2>nul || (echo Please install JDK 17, then reopen VS Code. & pause & exit /b 1)
where npm.cmd >nul 2>nul || (echo Please install Node.js LTS, then reopen VS Code. & pause & exit /b 1)
call tools\apache-maven-3.9.9\bin\mvn.cmd -f backend\pom.xml package -DskipTests
if errorlevel 1 (pause & exit /b 1)
pushd frontend
call npm.cmd ci
if errorlevel 1 (popd & pause & exit /b 1)
popd
echo Dependencies installed successfully.
pause
