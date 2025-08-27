# PowerShell script to transform all HTML content from San Jose, CA to Belgrade, MT
# Category: Ductless Mini split
# City: Belgrade
# State: MT

$baseDir = "c:\Users\alooma\Desktop\ductless-mini-splits-repair-san-jose-ca-main\ductless mini splits belgrade mt"

# Define replacement mappings
$replacements = @{
    # Basic location replacements
    "San Jose, CA" = "Belgrade, MT"
    "San Jose, California" = "Belgrade, Montana"
    "San Jose" = "Belgrade"
    "California" = "Montana"
    "CA" = "MT"
    
    # Zip codes and area references
    "95110|95111|95112|95113|95116|95117|95118|95119|95120|95121|95122|95123|95124|95125|95126|95127|95128|95129|95130|95131|95132|95133|95134|95135|95136|95138|95139|95140|95141|95148|95150|95151|95152|95153|95154|95155|95156|95157|95158|95159|95160|95161|95164|95170|95172|95173|95190|95191|95192|95193|95194|95196" = "59714, Gallatin County, Belgrade Montana"
    
    # Geographic and area references
    "South Bay" = "Gallatin Valley"
    "Bay Area" = "Gallatin County"
    "Santa Clara County" = "Gallatin County"
    "Silicon Valley" = "Gallatin Valley"
    "Mediterranean climate" = "continental climate"
    "mild winters" = "harsh winters"
    "hot summers" = "warm summers"
    
    # Company names and branding
    "San Jose Mini Splits" = "Belgrade Mini Splits"
    "San Jose Ductless Mini Splits" = "Belgrade Ductless Mini Splits"
    "sanjoseminisplits.com" = "belgrademinisplits.com"
    
    # Address information
    "1500 Technology Dr, San Jose, CA 95110" = "123 Main Street, Belgrade, MT 59714"
    "1500 Technology Dr" = "123 Main Street"
    
    # Geographic coordinates (San Jose to Belgrade)
    "37.3382" = "45.7766"
    "-121.8863" = "-111.1770"
    "37.2871" = "45.7766"
    "-121.9499" = "-111.1770"
    
    # Customer names in reviews (make them more Montana appropriate)
    "Maria Rodriguez" = "Sarah Johnson"
    "John Smith" = "Mike Thompson"
    "Jennifer Martinez" = "Emily Anderson"
    "David Wilson" = "Robert Nelson"
    
    # Location-specific references in reviews and content
    "Campbell" = "Belgrade"
    "Sunnyvale" = "Manhattan"
    "Milpitas" = "Three Forks"
    "Cupertino" = "Big Sky"
    "Fremont" = "Ennis"
    "Mountain View" = "Whitehall"
    "Palo Alto" = "Gallatin Gateway"
    "Santa Clara" = "Bozeman"
    "Union City" = "West Yellowstone"
    "Hayward" = "Virginia City"
    
    # Climate and environmental references
    "seasonal pollen, dust, and urban air pollution" = "Montana's temperature extremes, dust, and seasonal debris"
    "California's energy regulations" = "Montana's building codes"
    "tech campus buildings" = "ranch properties"
    "downtown San Jose's high-rise buildings" = "downtown Belgrade"
    "Victorian homes" = "farmhouses"
    "North San Jose" = "Belgrade residential areas"
    "East San Jose" = "rural Belgrade"
    "West San Jose" = "Belgrade suburbs"
    "San Jose International Airport" = "Belgrade High School"
    
    # Business and service area references
    "throughout San Jose" = "throughout Belgrade"
    "in San Jose" = "in Belgrade"
    "San Jose area" = "Belgrade area"
    "San Jose's" = "Belgrade's"
    "San Jose customers" = "Belgrade customers"
    "San Jose residents" = "Belgrade residents"
    "San Jose homes" = "Belgrade homes"
    "San Jose businesses" = "Belgrade businesses"
    "San Jose properties" = "Belgrade properties"
    "San Jose property" = "Belgrade property"
    "San Jose homeowner" = "Belgrade homeowner"
    "San Jose and surrounding" = "Belgrade and surrounding"
    "serving San Jose" = "serving Belgrade"
}

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $baseDir -Filter "*.html" -Recurse

foreach ($file in $htmlFiles) {
    Write-Host "Processing: $($file.FullName)"
    
    # Read file content
    $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
    
    # Apply all replacements
    foreach ($key in $replacements.Keys) {
        $content = $content -replace $key, $replacements[$key]
    }
    
    # Write updated content back to file
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8
    
    Write-Host "Updated: $($file.Name)"
}

Write-Host "Transformation complete! All HTML files have been updated for Belgrade, MT."
