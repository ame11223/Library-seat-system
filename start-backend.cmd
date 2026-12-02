@echo off
cd /d "%~dp0backend"
call ..\tools\apache-maven-3.9.9\bin\mvn.cmd spring-boot:run
pause
