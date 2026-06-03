$root = 'C:\car'
Set-Location -Path $root
$names = @('build','.dart_tool','.gradle','Pods')
Get-ChildItem -Path . -Directory -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { $names -contains $_.Name } | ForEach-Object {
    Write-Output ('Removing ' + $_.FullName)
    Remove-Item -LiteralPath $_.FullName -Recurse -Force -ErrorAction SilentlyContinue
}
$candidates = @('C:\car\.gradle','C:\car\android\.gradle','C:\car\Mycar\.gradle','C:\car\Mycar\android\.gradle')
foreach($p in $candidates){
    if(Test-Path $p){
        Write-Output ('Removing ' + $p)
        Remove-Item -LiteralPath $p -Recurse -Force -ErrorAction SilentlyContinue
    }
}
