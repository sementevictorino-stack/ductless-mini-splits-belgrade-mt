# Comprehensive fix for all corruption issues
$baseDir = "c:\Users\alooma\Desktop\ductless-mini-splits-repair-san-jose-ca-main\ductless mini splits belgrade mt"

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $baseDir -Filter "*.html" -Recurse

foreach ($file in $htmlFiles) {
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    
    # Fix all corrupted words systematically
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
    $content = $content -replace 'electriMTl', 'electrical'
    $content = $content -replace 'specifiMTtions', 'specifications'
    $content = $content -replace 'MTrry', 'carry'
    $content = $content -replace 'MTn', 'can'
    $content = $content -replace 'strategi', 'strategic'
    $content = $content -replace 'typiMTl', 'typical'
    $content = $content -replace 'sophistiMTted', 'sophisticated'
    $content = $content -replace 'MTpabilities', 'capabilities'
    $content = $content -replace 'notifiMTtions', 'notifications'
    $content = $content -replace 'MTrbon', 'carbon'
    $content = $content -replace 'Belgrade, MTlifornia', 'Belgrade, Montana'
    $content = $content -replace 'South Gallatin County', 'Gallatin County'
    $content = $content -replace 'strategiCally', 'strategically'
    
    # Fix any remaining CA -> MT issues that shouldn't have been changed
    $content = $content -replace 'Belgrade, MTlifornia', 'Belgrade, Montana'
    $content = $content -replace 'MTll ', 'Call '
    $content = $content -replace '95008, 95009', '59714'
    
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8 -NoNewline
}

Write-Output "Fixed all corruption in HTML files"
