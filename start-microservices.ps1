# PowerShell script to start Spring Boot Microservices
Write-Host "Starting Spring Boot Microservices..." -ForegroundColor Green

# Clean up any existing containers
Write-Host "Cleaning up existing containers..." -ForegroundColor Yellow
docker-compose down -v

# Start PostgreSQL first
Write-Host "Starting PostgreSQL..." -ForegroundColor Cyan
docker run -d --name microservices-postgres -e POSTGRES_DB=microservices_db -e POSTGRES_USER=postgres -e POSTGRES_PASSWORD=Mdsaif@123 -p 5432:5432 postgres:15-alpine

# Wait for PostgreSQL to be ready
Write-Host "Waiting for PostgreSQL to be ready..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

# Start Eureka Server
Write-Host "Starting Eureka Server..." -ForegroundColor Cyan
Start-Process -FilePath "cmd" -ArgumentList "/c", "cd eureka-server && mvn spring-boot:run" -WindowStyle Normal

# Wait for Eureka to start
Write-Host "Waiting for Eureka Server to start..." -ForegroundColor Yellow
Start-Sleep -Seconds 15

# Start API Gateway
Write-Host "Starting API Gateway..." -ForegroundColor Cyan
Start-Process -FilePath "cmd" -ArgumentList "/c", "cd api-gateway && mvn spring-boot:run" -WindowStyle Normal

# Start User Service
Write-Host "Starting User Service..." -ForegroundColor Cyan
Start-Process -FilePath "cmd" -ArgumentList "/c", "cd user-service && mvn spring-boot:run" -WindowStyle Normal

# Start Product Service
Write-Host "Starting Product Service..." -ForegroundColor Cyan
Start-Process -FilePath "cmd" -ArgumentList "/c", "cd product-service && mvn spring-boot:run" -WindowStyle Normal

# Start Cart Service
Write-Host "Starting Cart Service..." -ForegroundColor Cyan
Start-Process -FilePath "cmd" -ArgumentList "/c", "cd cart-service && mvn spring-boot:run" -WindowStyle Normal

# Start Payment Service
Write-Host "Starting Payment Service..." -ForegroundColor Cyan
Start-Process -FilePath "cmd" -ArgumentList "/c", "cd payment-service && mvn spring-boot:run" -WindowStyle Normal

Write-Host "All services are starting..." -ForegroundColor Green
Write-Host ""
Write-Host "Check the following URLs:" -ForegroundColor Yellow
Write-Host "- Eureka Dashboard: http://localhost:8761" -ForegroundColor White
Write-Host "- API Gateway: http://localhost:8080" -ForegroundColor White
Write-Host "- User Service: http://localhost:8081" -ForegroundColor White
Write-Host "- Product Service: http://localhost:8082" -ForegroundColor White
Write-Host "- Cart Service: http://localhost:8083" -ForegroundColor White
Write-Host "- Payment Service: http://localhost:8084" -ForegroundColor White
Write-Host ""
Write-Host "Press any key to continue..." -ForegroundColor Yellow
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

