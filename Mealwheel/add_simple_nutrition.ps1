# Simple script to add basic nutrition (calories + protein) to recipes without it

$scriptPath = "script.js"
$content = Get-Content $scriptPath -Raw

# Simple nutrition additions - just calories and protein for the main recipes missing it
$updates = @{
    '"Spaghetti Marinara": {' = '"Spaghetti Marinara": {
        prepTime: "15 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4",
        nutrition: {
            calories: 285,
            protein: "12g"
        },'
    
    '"Veggie Stir Fry": {' = '"Veggie Stir Fry": {
        prepTime: "15 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "3-4",
        nutrition: {
            calories: 165,
            protein: "8g"
        },'
    
    '"Rice Bowl": {' = '"Rice Bowl": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "2",
        nutrition: {
            calories: 385,
            protein: "14g"
        },'
}

# Apply the replacements
foreach ($find in $updates.Keys) {
    $replace = $updates[$find]
    $content = $content -replace [regex]::Escape($find), $replace
}

# Write back to file
$content | Set-Content $scriptPath -Encoding UTF8

Write-Host "Added basic nutrition data (calories and protein) to key recipes!" 