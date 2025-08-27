# Improved PowerShell script for precise content transformation
# Category: Ductless Mini split, City: Belgrade, State: MT

$baseDir = "c:\Users\alooma\Desktop\ductless-mini-splits-repair-san-jose-ca-main\ductless mini splits belgrade mt"

# Function to perform precise replacements
function Update-Content {
    param([string]$content)
    
    # Precise location replacements (word boundaries)
    $content = $content -replace '\bSan Jose, CA\b', 'Belgrade, MT'
    $content = $content -replace '\bSan Jose, California\b', 'Belgrade, Montana'
    $content = $content -replace '\bSan Jose\b', 'Belgrade'
    $content = $content -replace '\bCalifornia\b', 'Montana'
    $content = $content -replace '\bCA\b(?!\w)', 'MT'
    
    # Geographic references
    $content = $content -replace '\bSouth Bay\b', 'Gallatin Valley'
    $content = $content -replace '\bBay Area\b', 'Gallatin County'
    $content = $content -replace '\bSanta Clara County\b', 'Gallatin County'
    $content = $content -replace '\bSilicon Valley\b', 'Gallatin Valley'
    
    # Climate references
    $content = $content -replace 'Mediterranean climate', 'continental climate'
    $content = $content -replace 'mild winters', 'harsh winters'
    
    # Company branding
    $content = $content -replace 'San Jose Mini Splits', 'Belgrade Mini Splits'
    $content = $content -replace 'San Jose Ductless Mini Splits', 'Belgrade Ductless Mini Splits'
    $content = $content -replace 'sanjoseminisplits\.com', 'belgrademinisplits.com'
    
    # Addresses
    $content = $content -replace '1500 Technology Dr, San Jose, CA 95110', '123 Main Street, Belgrade, MT 59714'
    $content = $content -replace '1500 Technology Dr', '123 Main Street'
    
    # Coordinates
    $content = $content -replace '37\.3382', '45.7766'
    $content = $content -replace '-121\.8863', '-111.1770'
    $content = $content -replace '37\.2871', '45.7766'
    $content = $content -replace '-121\.9499', '-111.1770'
    
    # Zip codes
    $content = $content -replace '95008', '59714'
    $content = $content -replace '95110', '59714'
    
    # Customer names
    $content = $content -replace 'Maria Rodriguez', 'Sarah Johnson'
    $content = $content -replace 'John Smith', 'Mike Thompson'
    $content = $content -replace 'Jennifer Martinez', 'Emily Anderson'
    $content = $content -replace 'David Wilson', 'Robert Nelson'
    
    # Service area cities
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
    
    return $content
}

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $baseDir -Filter "*.html" -Recurse

Write-Host "Found $($htmlFiles.Count) HTML files to process"

foreach ($file in $htmlFiles) {
    Write-Host "Processing: $($file.Name)"
    
    try {
        # Read file content
        $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
        
        # Apply transformations
        $updatedContent = Update-Content -content $content
        
        # Write updated content back to file
        Set-Content -Path $file.FullName -Value $updatedContent -Encoding UTF8 -NoNewline
        
        Write-Host "✓ Updated: $($file.Name)" -ForegroundColor Green
    }
    catch {
        Write-Host "✗ Error processing $($file.Name): $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host "Transformation complete!" -ForegroundColor Yellow
