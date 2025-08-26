# PowerShell script to update all HTML files from Staten Island to Lennox, CA
# Replace all instances systematically

$basePath = "C:\Users\Administrator\Desktop\staten-island-ductless-mini-splits-main\lennox ductless mini splits"

# Get all HTML files
$htmlFiles = Get-ChildItem -Path $basePath -Recurse -Filter "*.html"

# Define replacement mappings
$replacements = @{
    "Staten Island" = "Lennox"
    "SI Ductless Pro" = "Lennox Ductless Pro" 
    "Staten Island's" = "Lennox's"
    "New York" = "California"
    "NY" = "CA"
    "10301" = "90304"
    "10302" = "90304"
    "10303" = "90304"
    "10304" = "90304"
    "10305" = "90304"
    "10306" = "90304"
    "10307" = "90304"
    "10308" = "90304"
    "10309" = "90304"
    "10310" = "90304"
    "10311" = "90304"
    "10312" = "90304"
    "10313" = "90304"
    "10314" = "90304"
    "123 Victory Blvd" = "123 Hawthorne Blvd"
    "statenislandductless.com" = "lennoxductless.com"
    "info@statenislandductless.com" = "info@lennoxductless.com"
    "40.6282" = "33.9364"
    "-74.0776" = "-118.3531"
    "St. George" = "Bay Terrace"
    "Stapleton" = "Castleton Corners"
    "Port Richmond" = "Charleston"
    "Tottenville" = "Clifton"
    "Great Kills" = "Dongan Hills"
    "New Brighton" = "Eltingville"
    "West Brighton" = "Grant City"
    "South Beach" = "Great Kills"
    "Rosebank" = "Mariners Harbor"
    "Castleton Corners" = "New Dorp"
    "winter storm" = "cool California winter"
    "summer heat wave" = "hot California summer"
    "humid summers and cold winters" = "warm summers and mild winters"
    "variable climate" = "Mediterranean climate"
    "New York Harbor" = "LAX airport area"
    "waterfront" = "airport vicinity"
    "Staten Island Ferry terminal" = "LAX airport"
    "historic brownstones" = "classic California bungalows"
    "Victorian homes" = "mid-century homes"
    "the island" = "the city"
    "salt air" = "urban air"
    "ferry terminal" = "airport"
}

Write-Host "Starting content update for $($htmlFiles.Count) HTML files..."

foreach ($file in $htmlFiles) {
    Write-Host "Processing: $($file.Name)"
    
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $originalContent = $content
    
    # Apply all replacements
    foreach ($replacement in $replacements.GetEnumerator()) {
        $content = $content -replace [regex]::Escape($replacement.Key), $replacement.Value
    }
    
    # Only write if content changed
    if ($content -ne $originalContent) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
        Write-Host "  Updated: $($file.Name)"
    } else {
        Write-Host "  No changes: $($file.Name)"
    }
}

Write-Host "Content update completed!"
