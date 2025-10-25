@echo off
echo Starting Spring Boot Microservices...

echo Starting PostgreSQL...
docker run -d --name microservices-postgres -e POSTGRES_DB=microservices_db -e POSTGRES_USER=postgres -e POSTGRES_PASSWORD=Mdsaif@123 -p 5432:5432 postgres:15-alpine

echo Waiting for PostgreSQL to start...
timeout /t 10 /nobreak > nul

echo Starting Eureka Server...
start "Eureka Server" cmd /k "cd eureka-server && mvn spring-boot:run"

echo Waiting for Eureka to start...
timeout /t 15 /nobreak > nul

echo Starting API Gateway...
start "API Gateway" cmd /k "cd api-gateway && mvn spring-boot:run"

echo Starting User Service...
start "User Service" cmd /k "cd user-service && mvn spring-boot:run"

echo Starting Product Service...
start "Product Service" cmd /k "cd product-service && mvn spring-boot:run"

echo Starting Cart Service...
start "Cart Service" cmd /k "cd cart-service && mvn spring-boot:run"

echo Starting Payment Service...
start "Payment Service" cmd /k "cd payment-service && mvn spring-boot:run"

echo All services are starting...
echo.
echo Check the following URLs:
echo - Eureka Dashboard: http://localhost:8761
echo - API Gateway: http://localhost:8080
echo - User Service: http://localhost:8081
echo - Product Service: http://localhost:8082
echo - Cart Service: http://localhost:8083
echo - Payment Service: http://localhost:8084
echo.
echo Press any key to exit...
pause > nul


