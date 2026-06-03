$paths = @()
if ($env:FLUTTER_ROOT -and $env:FLUTTER_ROOT -ne '') {
    $paths += Join-Path $env:FLUTTER_ROOT 'bin\cache'
}
if ($env:LOCALAPPDATA -and $env:LOCALAPPDATA -ne '') {
    $paths += Join-Path $env:LOCALAPPDATA 'Flutter\cache'
}
if ($env:APPDATA -and $env:APPDATA -ne '') {
    $paths += Join-Path $env:APPDATA 'Pub\Cache'
}
if ($env:USERPROFILE -and $env:USERPROFILE -ne '') {
    $paths += Join-Path $env:USERPROFILE '.pub-cache'
}
$paths = $paths | Select-Object -Unique
foreach ($p in $paths) {
    if (Test-Path $p) {
        Write-Output ("Removing global cache: " + $p)
        try {
            Remove-Item -LiteralPath $p -Recurse -Force -ErrorAction Stop
        } catch {
            Write-Output ("Failed to remove " + $p + ": " + $_.Exception.Message)
        }
    } else {
        Write-Output ("Not found: " + $p)
    }
}
Write-Output "Global cache deletion script complete."