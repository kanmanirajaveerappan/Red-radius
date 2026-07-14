$listener = New-Object System.Net.HttpListener
$listener.IgnoreWriteExceptions = $true

# Add multiple prefixes to listen on all interfaces
$listener.Prefixes.Add("http://localhost:8000/")
$listener.Prefixes.Add("http://127.0.0.1:8000/")
$listener.Prefixes.Add("http://+:8000/")

try {
    $listener.Start()
    Write-Host ""
    Write-Host "=========================================="
    Write-Host "  RED RADIUS SERVER RUNNING"
    Write-Host "=========================================="
    Write-Host ""
    Write-Host "Access locally:"
    Write-Host "  http://localhost:8000"
    Write-Host "  http://127.0.0.1:8000"
    Write-Host ""
    Write-Host "Share with others on WiFi:"
    Write-Host "  http://172.20.10.2:8000"
    Write-Host "  http://172.20.10.2:8000/share.html"
    Write-Host ""
    Write-Host "Waiting for connections..."
    Write-Host ""
} catch {
    Write-Host "ERROR: Cannot start server"
    Write-Host "You may need to run as Administrator"
    Write-Host ""
    Write-Host "Trying with localhost only..."
    
    # Fallback to localhost only
    $listener.Prefixes.Clear()
    $listener.Prefixes.Add("http://localhost:8000/")
    $listener.Start()
    
    Write-Host "Server running (local access only)"
    Write-Host "  http://localhost:8000"
}

while ($listener.IsListening) {
    try {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response
        
        $filePath = $request.Url.LocalPath -replace '^/', ''
        if ([string]::IsNullOrEmpty($filePath) -or $filePath -eq "/") {
            $filePath = "home"
        }
        
        $fullPath = Join-Path (Get-Location) $filePath
        
        if (Test-Path $fullPath -PathType Leaf) {
            $fileContent = [System.IO.File]::ReadAllBytes($fullPath)
            $response.ContentLength64 = $fileContent.Length
            
            if ($fullPath -match "\.html$") {
                $response.ContentType = "text/html"
            } elseif ($fullPath -match "\.js$") {
                $response.ContentType = "application/javascript"
            } elseif ($fullPath -match "\.css$") {
                $response.ContentType = "text/css"
            }
            
            $response.OutputStream.Write($fileContent, 0, $fileContent.Length)
        } else {
            $response.StatusCode = 404
        }
        
        $response.Close()
    } catch {
        Write-Host "Error: $_"
    }
}

$listener.Stop()
$listener.Dispose()
