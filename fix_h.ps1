$files = @('index.html','about.html','services.html','team.html','contact.html','consulatat.html','legal.html','privacy.html','terms.html')
$base = 'c:\Users\RAO JATIN\New folder'
foreach ($f in $files) {
    $path = Join-Path $base $f
    $c = [System.IO.File]::ReadAllText($path)
    $n = $c.Replace('py-unit h-20 w-full', 'py-unit h-16 w-full')
    if ($n -ne $c) { [System.IO.File]::WriteAllText($path, $n); Write-Host "Fixed: $f" }
    else { Write-Host "No change: $f" }
}
