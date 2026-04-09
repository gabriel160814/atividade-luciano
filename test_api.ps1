# Teste de registro
$body = @{
    name = "Gabriel"
    email = "gabriel@email.com"
    password = "123456"
} | ConvertTo-Json

try {
    $response = Invoke-WebRequest -Uri "http://localhost:3000/register" -Method POST -ContentType "application/json" -Body $body
    Write-Host "Registro bem-sucedido:" -ForegroundColor Green
    $response.Content
} catch {
    Write-Host "Erro no registro:" -ForegroundColor Red
    $_.Exception.Message
}

# Teste de login
$loginBody = @{
    email = "gabriel@email.com"
    password = "123456"
} | ConvertTo-Json

try {
    $loginResponse = Invoke-WebRequest -Uri "http://localhost:3000/login" -Method POST -ContentType "application/json" -Body $loginBody
    Write-Host "`nLogin bem-sucedido:" -ForegroundColor Green
    $loginContent = $loginResponse.Content | ConvertFrom-Json
    $loginContent

    # Extrair token
    $token = $loginContent.token
    Write-Host "`nToken obtido: $token" -ForegroundColor Yellow

    # Teste da rota protegida
    $headers = @{
        "Authorization" = "Bearer $token"
    }

    try {
        $profileResponse = Invoke-WebRequest -Uri "http://localhost:3000/profile" -Method GET -Headers $headers
        Write-Host "`nRota protegida acessada:" -ForegroundColor Green
        $profileResponse.Content
    } catch {
        Write-Host "`nErro na rota protegida:" -ForegroundColor Red
        $_.Exception.Message
    }

} catch {
    Write-Host "`nErro no login:" -ForegroundColor Red
    $_.Exception.Message
}