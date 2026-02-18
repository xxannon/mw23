# Fix ALL dietary combinations - comprehensive approach
$content = Get-Content "script.js" -Raw

Write-Host "Fixing ALL dietary combinations..."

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

# === MEAT CATEGORIZATION ===
Write-Host "Adding HALAL tags to all appropriate meats..."

# HALAL: All chicken, beef, turkey, lamb, and seafood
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

Write-Host "Adding KOSHER tags..."

# KOSHER: All fish/seafood + vegetarian dishes
$content = Add-DietaryTag $content 'name: "[^"]*[Ff]ish[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]almon[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Cc]od[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Tt]ilapia[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Tt]una[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]hrimp[^"]*"' "kosher"
$content = Add-DietaryTag $content 'name: "[^"]*[Cc]atfish[^"]*"' "kosher"
$content = Add-DietaryTag $content 'dietary: \[[^\]]*"vegetarian"[^\]]*\]' "kosher"

# === DIETARY RESTRICTIONS ===
Write-Host "Adding GLUTEN-FREE tags..."

# GLUTEN-FREE: Naturally gluten-free dishes
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]alad[^"]*"' "gluten-free"
$content = Add-DietaryTag $content 'name: "[^"]*[Rr]ice[^"]*"' "gluten-free"
$content = Add-DietaryTag $content 'name: "[^"]*[Qq]uinoa[^"]*"' "gluten-free"
$content = Add-DietaryTag $content 'name: "[^"]*[Ee]ggs[^"]*"' "gluten-free"
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]teak[^"]*"' "gluten-free"
$content = Add-DietaryTag $content 'name: "[^"]*[Cc]hops[^"]*"' "gluten-free"
$content = Add-DietaryTag $content 'name: "[^"]*Grilled[^"]*"' "gluten-free"
$content = Add-DietaryTag $content 'name: "[^"]*Baked[^"]*"' "gluten-free"

Write-Host "Adding DAIRY-FREE tags..."

# DAIRY-FREE: Meat, fish, and vegan dishes (not cheese/cream based)
$content = Add-DietaryTag $content 'dietary: \[[^\]]*"vegan"[^\]]*\]' "dairy-free"
$content = Add-DietaryTag $content 'name: "[^"]*Grilled[^"]*"' "dairy-free"
$content = Add-DietaryTag $content 'name: "[^"]*Baked[^"]*"' "dairy-free"
$content = Add-DietaryTag $content 'name: "[^"]*Teriyaki[^"]*"' "dairy-free"
$content = Add-DietaryTag $content 'name: "[^"]*Stir Fry[^"]*"' "dairy-free"

Write-Host "Adding HEALTHY tags..."

# HEALTHY: Lean proteins, vegetables, salads
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]alad[^"]*"' "healthy"
$content = Add-DietaryTag $content 'name: "[^"]*[Vv]egetable[^"]*"' "healthy"
$content = Add-DietaryTag $content 'name: "[^"]*Grilled[^"]*"' "healthy"
$content = Add-DietaryTag $content 'name: "[^"]*Baked[^"]*"' "healthy"
$content = Add-DietaryTag $content 'name: "[^"]*[Qq]uinoa[^"]*"' "healthy"
$content = Add-DietaryTag $content 'name: "[^"]*[Ll]entil[^"]*"' "healthy"
$content = Add-DietaryTag $content 'dietary: \[[^\]]*"vegan"[^\]]*\]' "healthy"

Write-Host "Adding HIGH-PROTEIN tags..."

# HIGH-PROTEIN: All meat, fish, eggs, beans
$content = Add-DietaryTag $content 'name: "[^"]*[Cc]hicken[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Bb]eef[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Tt]urkey[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Ll]amb[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Ff]ish[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]almon[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]hrimp[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Tt]una[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Ee]ggs[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Bb]eans[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Ll]entil[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Qq]uinoa[^"]*"' "high-protein"
$content = Add-DietaryTag $content 'name: "[^"]*[Cc]heese[^"]*"' "high-protein"

Write-Host "Adding LOW-CARB tags..."

# LOW-CARB: Meat, fish, salads, vegetables (not rice/pasta/bread)
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]alad[^"]*"' "low-carb"
$content = Add-DietaryTag $content 'name: "[^"]*[Ss]teak[^"]*"' "low-carb"
$content = Add-DietaryTag $content 'name: "[^"]*[Cc]hops[^"]*"' "low-carb"
$content = Add-DietaryTag $content 'name: "[^"]*Grilled[^"]*"' "low-carb"
$content = Add-DietaryTag $content 'name: "[^"]*Baked[^"]*"' "low-carb"
$content = Add-DietaryTag $content 'name: "[^"]*[Ee]ggs[^"]*"' "low-carb"
$content = Add-DietaryTag $content 'name: "[^"]*Wings[^"]*"' "low-carb"
$content = Add-DietaryTag $content 'name: "[^"]*[Vv]egetable[^"]*"' "low-carb"

# === ENSURE VEGETARIAN COMPATIBILITY ===
Write-Host "Ensuring vegetarian dishes have all appropriate tags..."

# Add kosher and halal to all vegetarian/vegan dishes
$content = Add-DietaryTag $content 'dietary: \[[^\]]*"vegetarian"[^\]]*\]' "kosher"
$content = Add-DietaryTag $content 'dietary: \[[^\]]*"vegetarian"[^\]]*\]' "halal"
$content = Add-DietaryTag $content 'dietary: \[[^\]]*"vegan"[^\]]*\]' "kosher"
$content = Add-DietaryTag $content 'dietary: \[[^\]]*"vegan"[^\]]*\]' "halal"

# === CLEAN UP ===
Write-Host "Cleaning up formatting..."

# Remove any exact duplicate tags
$content = $content -replace '("([^"]+)"[^,\]]*),\s*("\2")(?=[\],])', '$1'

# Fix formatting issues
$content = $content -replace '\[,\s*', '['
$content = $content -replace ',\s*,', ','
$content = $content -replace ',\s*\]', ']'

Write-Host ""
Write-Host "=== DIETARY COMBINATIONS FIXED ==="
Write-Host "✅ HALAL: Chicken, beef, turkey, lamb, seafood + vegetarian"
Write-Host "✅ KOSHER: Fish, seafood + all vegetarian dishes"
Write-Host "✅ GLUTEN-FREE: Naturally GF dishes (meat, salads, rice)"
Write-Host "✅ DAIRY-FREE: Vegan + plain meat/fish dishes"
Write-Host "✅ HEALTHY: Lean proteins, vegetables, salads"
Write-Host "✅ HIGH-PROTEIN: All meat, fish, eggs, beans, cheese"
Write-Host "✅ LOW-CARB: Meat, fish, salads, vegetables"
Write-Host "✅ VEGETARIAN/VEGAN: Now have kosher + halal tags"
Write-Host ""
Write-Host "All combinations should now work properly!"

# Write back to file
$content | Set-Content "script.js" 