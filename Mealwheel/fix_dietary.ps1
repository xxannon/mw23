# Fix dietary tags for ALL dietary options
$content = Get-Content "script.js" -Raw

Write-Host "Fixing ALL dietary tags..."

# Function to add dietary tag if not already present
function Add-DietaryTag($content, $pattern, $newTag) {
    $lines = $content -split "`n"
    for ($i = 0; $i -lt $lines.Length; $i++) {
        if ($lines[$i] -match $pattern) {
            $line = $lines[$i]
            # Check if tag already exists
            if ($line -notmatch "`"$newTag`"") {
                # Add the new tag before the closing bracket
                $line = $line -replace '\]', ", `"$newTag`"]"
                $lines[$i] = $line
            }
        }
    }
    return ($lines -join "`n")
}

# Add HALAL to chicken, beef, turkey, lamb, and seafood
$content = Add-DietaryTag $content 'name: "[^"]*[Cc]hicken[^"]*"' "halal"
$content = Add-DietaryTag $content 'name: "[^"]*[Bb]eef[^"]*"' "halal"
$content = Add-DietaryTag $content 'name: "[^"]*[Tt]urkey[^"]*"' "halal"
$content = Add-DietaryTag $content 'name: "[^"]*[Ll]amb[^"]*"' "halal"
$content = Add-DietaryTag $content 'name: "[^"]*[Ff]ish[^"]*"' "halal"
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]almon[^"]*"' "halal"
$content = Add-DietaryTag $content 'name: "[^"]*[Cc]od[^"]*"' "halal"
$content = Add-DietaryTag $content 'name: "[^"]*[Tt]ilapia[^"]*"' "halal"
$content = Add-DietaryTag $content 'name: "[^"]*[Tt]una[^"]*"' "halal"
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]hrimp[^"]*"' "halal"
$content = Add-DietaryTag $content 'name: "[^"]*[Cc]atfish[^"]*"' "halal"

# Add KOSHER to fish/seafood and vegetarian dishes
$content = Add-DietaryTag $content 'name: "[^"]*[Ff]ish[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]almon[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Cc]od[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Tt]ilapia[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Tt]una[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]hrimp[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Cc]atfish[^"]*"' "kosher"
$content = Add-DietaryTag $content 'dietary: \[[^\]]*"vegetarian"[^\]]*\]' "kosher"

# Add GLUTEN-FREE to naturally gluten-free dishes
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]alad[^"]*"' "gluten-free"
$content = Add-DietaryTag $content 'name: "[^"]*[Rr]ice[^"]*"' "gluten-free"
$content = Add-DietaryTag $content 'name: "[^"]*[Qq]uinoa[^"]*"' "gluten-free"
$content = Add-DietaryTag $content 'name: "[^"]*[Ee]ggs[^"]*"' "gluten-free"

# Clean up any duplicate tags and malformed arrays
$content = $content -replace '(, "[^"]*")(, "\1")+', '$1'  # Remove exact duplicates
$content = $content -replace '\[, ', '['  # Fix arrays that start with comma
$content = $content -replace ', , ', ', '  # Fix double commas

Write-Host "Fixed ALL dietary tags!"
Write-Host "Added halal tags to chicken, beef, turkey, lamb, and seafood"
Write-Host "Added kosher tags to seafood and vegetarian dishes"
Write-Host "Added gluten-free tags to appropriate dishes"

# Write back to file
$content | Set-Content "script.js" 