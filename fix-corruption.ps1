# Fix corruption caused by over-replacement
$baseDir = "c:\Users\alooma\Desktop\ductless-mini-splits-repair-san-jose-ca-main\ductless mini splits belgrade mt"

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $baseDir -Filter "*.html" -Recurse

foreach ($file in $htmlFiles) {
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    
    # Fix corrupted words
    $content = $content -replace 'sMTle', 'scale'
    $content = $content -replace 'loMTtion', 'location'
    $content = $content -replace 'appliMTtion', 'application'
    $content = $content -replace 'LoMTl', 'Local'
    $content = $content -replace 'addressLoMTlity', 'addressLocality'
    $content = $content -replace 'unesMTpe', 'unescape'
    $content = $content -replace 'MTll', 'Call'
    $content = $content -replace 'eduMTtion', 'education'
    $content = $content -replace 'mediMTtion', 'mediation'
    $content = $content -replace 'certifiMTtion', 'certification'
    $content = $content -replace 'signifiMTnt', 'significant'
    $content = $content -replace 'loMTted', 'located'
    $content = $content -replace 'dupliMTte', 'duplicate'
    $content = $content -replace 'communiMTtion', 'communication'
    $content = $content -replace 'qualifiMTtions', 'qualifications'
    $content = $content -replace 'speciMTlists', 'specialists'
    $content = $content -replace 'techniMTl', 'technical'
    $content = $content -replace 'practiMTl', 'practical'
    
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8 -NoNewline
}

Write-Output "Fixed corruption in HTML files"
