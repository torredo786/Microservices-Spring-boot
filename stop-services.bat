@echo off
echo Stopping Spring Boot Microservices...

echo Stopping all Java processes...
taskkill /f /im java.exe 2>nul

echo Stopping PostgreSQL container...
docker stop microservices-postgres 2>nul
docker rm microservices-postgres 2>nul

echo All services stopped!
pause


