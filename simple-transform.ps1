# Simple transformation script for Belgrade, MT
$baseDir = "c:\Users\alooma\Desktop\ductless-mini-splits-repair-san-jose-ca-main\ductless mini splits belgrade mt"

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $baseDir -Filter "*.html" -Recurse

Write-Host "Found $($htmlFiles.Count) HTML files to process"

foreach ($file in $htmlFiles) {
    Write-Host "Processing: $($file.Name)"
    
    # Read file content
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    
    # Simple replacements
    $content = $content -replace '\bSan Jose, CA\b', 'Belgrade, MT'
    $content = $content -replace '\bSan Jose, California\b', 'Belgrade, Montana'
    $content = $content -replace '\bSan Jose\b', 'Belgrade'
    $content = $content -replace '\bCalifornia\b', 'Montana'
    $content = $content -replace 'San Jose Mini Splits', 'Belgrade Mini Splits'
    $content = $content -replace 'San Jose Ductless Mini Splits', 'Belgrade Ductless Mini Splits'
    $content = $content -replace '\bCampbell\b', 'Livingston'
    $content = $content -replace '\bSunnyvale\b', 'Manhattan'
    $content = $content -replace '\bMilpitas\b', 'Three Forks'
    $content = $content -replace '\bCupertino\b', 'Big Sky'
    $content = $content -replace '\bFremont\b', 'Ennis'
    $content = $content -replace '\bMountain View\b', 'Whitehall'
    $content = $content -replace '\bPalo Alto\b', 'Gallatin Gateway'
    $content = $content -replace '\bSanta Clara\b', 'Bozeman'
    $content = $content -replace '\bUnion City\b', 'West Yellowstone'
    $content = $content -replace '\bHayward\b', 'Virginia City'
    
    # Write updated content back to file
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8 -NoNewline
    
    Write-Host "Updated: $($file.Name)"
}

Write-Host "Transformation complete!"
