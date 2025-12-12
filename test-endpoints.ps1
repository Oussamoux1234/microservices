# Microservices Test Script
# This script tests all endpoints after services are running

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Microservices TP - API Test Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Make sure all services are running first!" -ForegroundColor Yellow
Write-Host ""

# Function to test endpoint
function Test-Endpoint {
    param (
        [string]$Url,
        [string]$Name
    )
    
    Write-Host "Testing: $Name" -ForegroundColor Cyan
    Write-Host "URL: $Url" -ForegroundColor Gray
    
    try {
        $response = Invoke-RestMethod -Uri $Url -Method Get -ErrorAction Stop
        Write-Host "✓ SUCCESS" -ForegroundColor Green
        Write-Host ($response | ConvertTo-Json -Depth 3) -ForegroundColor White
    }
    catch {
        Write-Host "✗ FAILED: $($_.Exception.Message)" -ForegroundColor Red
    }
    
    Write-Host ""
}

# Test Eureka
Write-Host "========================================" -ForegroundColor Yellow
Write-Host "1. Testing Eureka Dashboard" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Test-Endpoint -Url "http://localhost:8761/actuator/health" -Name "Eureka Health Check"

# Test via Gateway
Write-Host "========================================" -ForegroundColor Yellow
Write-Host "2. Testing User Service via Gateway" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Test-Endpoint -Url "http://localhost:8080/users" -Name "Get All Users"
Test-Endpoint -Url "http://localhost:8080/users/1" -Name "Get User by ID (1)"

Write-Host "========================================" -ForegroundColor Yellow
Write-Host "3. Testing Product Service via Gateway" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Test-Endpoint -Url "http://localhost:8080/produits" -Name "Get All Products"

# Test Direct Access
Write-Host "========================================" -ForegroundColor Yellow
Write-Host "4. Testing Direct Service Access" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Test-Endpoint -Url "http://localhost:8084/users" -Name "User Service Direct (Port 8084)"
Test-Endpoint -Url "http://localhost:8083/produits" -Name "Product Service Direct (Port 8083)"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Testing Complete!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Open in browser:" -ForegroundColor Yellow
Write-Host "- Eureka Dashboard: http://localhost:8761" -ForegroundColor White
Write-Host "- Users API: http://localhost:8080/users" -ForegroundColor White
Write-Host "- Products API: http://localhost:8080/produits" -ForegroundColor White
Write-Host ""
