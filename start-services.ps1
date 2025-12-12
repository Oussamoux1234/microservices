# Microservices Startup Script
# This script builds and starts all microservices in the correct order

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Microservices TP - Startup Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Build the entire project
Write-Host "Step 1: Building the project..." -ForegroundColor Yellow
cd "c:\Projets IntelliJ IDEA\microserv"
mvn clean install -DskipTests

if ($LASTEXITCODE -ne 0) {
    Write-Host "Build failed! Please check the errors above." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Build completed successfully!" -ForegroundColor Green
Write-Host ""

# Step 2: Instructions for running services
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Manual Startup Instructions:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Open 4 separate PowerShell windows and run these commands:" -ForegroundColor White
Write-Host ""

Write-Host "Terminal 1 - Discovery Server (Eureka):" -ForegroundColor Yellow
Write-Host 'cd "c:\Projets IntelliJ IDEA\microserv\discovery-server"' -ForegroundColor White
Write-Host "mvn spring-boot:run" -ForegroundColor White
Write-Host "Wait for: 'Started DiscoveryServerApplication'" -ForegroundColor Green
Write-Host "Then access: http://localhost:8761" -ForegroundColor Cyan
Write-Host ""

Write-Host "Terminal 2 - User Service:" -ForegroundColor Yellow
Write-Host 'cd "c:\Projets IntelliJ IDEA\microserv\user-service"' -ForegroundColor White
Write-Host "mvn spring-boot:run" -ForegroundColor White
Write-Host "Wait for: 'Started UserServiceApplication'" -ForegroundColor Green
Write-Host ""

Write-Host "Terminal 3 - Product Service:" -ForegroundColor Yellow
Write-Host 'cd "c:\Projets IntelliJ IDEA\microserv\product-service"' -ForegroundColor White
Write-Host "mvn spring-boot:run" -ForegroundColor White
Write-Host "Wait for: 'Started ProductServiceApplication'" -ForegroundColor Green
Write-Host ""

Write-Host "Terminal 4 - Gateway:" -ForegroundColor Yellow
Write-Host 'cd "c:\Projets IntelliJ IDEA\microserv\gateway"' -ForegroundColor White
Write-Host "mvn spring-boot:run" -ForegroundColor White
Write-Host "Wait for: 'Started GatewayApplication'" -ForegroundColor Green
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Test URLs (After all services are running):" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Eureka Dashboard: http://localhost:8761" -ForegroundColor Cyan
Write-Host "Users (via Gateway): http://localhost:8080/users" -ForegroundColor Cyan
Write-Host "Products (via Gateway): http://localhost:8080/produits" -ForegroundColor Cyan
Write-Host "Specific User: http://localhost:8080/users/1" -ForegroundColor Cyan
Write-Host ""
