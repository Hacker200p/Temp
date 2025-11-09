# API Test Script for Customer Support System
# Make sure the server is running first: cargo run --bin customer_support_system

Write-Host "=== Testing Customer Support System API ===" -ForegroundColor Green
Write-Host ""

# Test 1: Create User
Write-Host "Test 1: Creating user..." -ForegroundColor Cyan
try {
    $createUser = Invoke-RestMethod -Method Post -Uri "http://127.0.0.1:3000/users" `
        -Body '{"email":"alice@example.com","name":"Alice","password_hash":"password123","role":"admin"}' `
        -ContentType "application/json"
    Write-Host "✓ User created successfully!" -ForegroundColor Green
    Write-Host "  User ID: $($createUser.id)"
    Write-Host "  Name: $($createUser.name)"
    Write-Host "  Email: $($createUser.email)"
    Write-Host "  Role: $($createUser.role)"
    Write-Host ""
} catch {
    Write-Host "✗ Failed to create user: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

# Test 2: Login
Write-Host "Test 2: Logging in..." -ForegroundColor Cyan
try {
    $login = Invoke-RestMethod -Method Post -Uri "http://127.0.0.1:3000/login" `
        -Body '{"email":"alice@example.com","password":"password123"}' `
        -ContentType "application/json"
    $token = $login.token
    Write-Host "✓ Login successful!" -ForegroundColor Green
    Write-Host "  Token: $($token.Substring(0, 20))..." 
    Write-Host ""
} catch {
    Write-Host "✗ Failed to login: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

# Test 3: List Users (requires auth)
if ($token) {
    Write-Host "Test 3: Listing users (authenticated)..." -ForegroundColor Cyan
    try {
        $headers = @{ Authorization = "Bearer $token" }
        $users = Invoke-RestMethod -Method Get -Uri "http://127.0.0.1:3000/users" -Headers $headers
        Write-Host "✓ Retrieved $($users.Count) user(s)" -ForegroundColor Green
        $users | ForEach-Object {
            Write-Host "  - $($_.name) ($($_.email)) - Role: $($_.role)"
        }
        Write-Host ""
    } catch {
        Write-Host "✗ Failed to list users: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host ""
    }
} else {
    Write-Host "⚠ Skipping Test 3 - No token available" -ForegroundColor Yellow
    Write-Host ""
}

# Test 4: Create Customer
Write-Host "Test 4: Creating customer..." -ForegroundColor Cyan
try {
    $customer = Invoke-RestMethod -Method Post -Uri "http://127.0.0.1:3000/customers" `
        -Body '{"name":"John Doe","email":"john@example.com","phone":"555-1234"}' `
        -ContentType "application/json"
    Write-Host "✓ Customer created!" -ForegroundColor Green
    Write-Host "  Customer ID: $($customer.id)"
    Write-Host "  Name: $($customer.name)"
    Write-Host ""
} catch {
    Write-Host "✗ Failed to create customer: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

Write-Host "=== Tests Complete ===" -ForegroundColor Green
Write-Host ""
Write-Host "Access Swagger UI at: http://127.0.0.1:3000/" -ForegroundColor Yellow
