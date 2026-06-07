$files = @('index.html','about.html','services.html','team.html','contact.html','consulatat.html','legal.html','privacy.html','terms.html')
$base = 'c:\Users\RAO JATIN\New folder'

$newBtn = @'
<button class="site-menu-toggle md:hidden" id="menu-toggle" type="button" aria-label="Open menu" aria-controls="mobile-menu" aria-expanded="false">
<span class="hamburger-box">
<span class="hamburger-line"></span>
<span class="hamburger-line"></span>
<span class="hamburger-line"></span>
</span>
</button>
'@

foreach ($f in $files) {
    $path = Join-Path $base $f
    $content = [System.IO.File]::ReadAllText($path)
    $pattern = '(?s)<button class="site-menu-toggle md:hidden text-primary focus:outline-none" id="menu-toggle"[^>]*>.*?</button>'
    $new = [regex]::Replace($content, $pattern, $newBtn.Trim())
    if ($new -ne $content) {
        [System.IO.File]::WriteAllText($path, $new)
        Write-Host "Fixed: $f"
    } else {
        Write-Host "No match: $f"
    }
}
