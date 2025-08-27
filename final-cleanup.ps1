# Final cleanup script to fix remaining corruption
$baseDir = "c:\Users\alooma\Desktop\ductless-mini-splits-repair-san-jose-ca-main\ductless mini splits belgrade mt"

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $baseDir -Filter "*.html" -Recurse

foreach ($file in $htmlFiles) {
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    
    # Fix remaining corruption issues
    $content = $content -replace 'twitter:MTrd', 'twitter:card'
    $content = $content -replace 'service-MTrd', 'service-card'
    $content = $content -replace 'location-MTrd', 'location-card'
    $content = $content -replace 'MTrd', 'card'
    
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8 -NoNewline
}

Write-Output "Final cleanup completed"
