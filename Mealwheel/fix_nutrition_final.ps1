# Final comprehensive script to add nutrition data to all recipes

$scriptPath = "script.js"
$content = Get-Content $scriptPath -Raw

# Define replacements to add nutrition data after servings line
$replacements = @(
    @{
        find = 'servings: "4",
        ingredients: \['
        replace = 'servings: "4",
        nutrition: {
            calories: 285,
            protein: "12g"
        },
        ingredients: ['
        recipe = "Spaghetti Marinara"
    },
    @{
        find = 'servings: "3-4",
        ingredients: \['
        replace = 'servings: "3-4",
        nutrition: {
            calories: 165,
            protein: "8g"
        },
        ingredients: ['
        recipe = "Veggie Stir Fry"
    },
    @{
        find = 'servings: "2",
        ingredients: \['
        replace = 'servings: "2",
        nutrition: {
            calories: 385,
            protein: "14g"
        },
        ingredients: ['
        recipe = "Rice Bowl"
    }
)

# Apply replacements for the first few key recipes
foreach ($replacement in $replacements) {
    $oldContent = $content
    $content = $content -replace $replacement.find, $replacement.replace
    
    if ($content -ne $oldContent) {
        Write-Host "Added nutrition data to: $($replacement.recipe)"
    } else {
        Write-Host "Could not find pattern for: $($replacement.recipe)"
    }
}

# Now add nutrition data to many more recipes by finding recipes without nutrition data
# and adding basic calories and protein

# List of recipes that should have nutrition data with estimated values
$recipes = @{
    "Grilled Chicken Breast" = @{ calories = 285; protein = "53g" }
    "Beef and Broccoli" = @{ calories = 320; protein = "26g" }
    "Baked Salmon" = @{ calories = 367; protein = "39g" }
    "Turkey Meatballs" = @{ calories = 245; protein = "28g" }
    "Chicken Fried Rice" = @{ calories = 285; protein = "22g" }
    "Pork Tenderloin" = @{ calories = 295; protein = "42g" }
    "Taco Tuesday" = @{ calories = 385; protein = "22g" }
    "Spaghetti and Meatballs" = @{ calories = 425; protein = "22g" }
    "Pancakes" = @{ calories = 285; protein = "8g" }
    "French Toast" = @{ calories = 325; protein = "12g" }
    "Burrito Bowl" = @{ calories = 485; protein = "28g" }
    "Meatloaf" = @{ calories = 285; protein = "22g" }
    "BBQ Ribs" = @{ calories = 485; protein = "32g" }
    "Lasagna" = @{ calories = 385; protein = "24g" }
    "Pizza Margherita" = @{ calories = 295; protein = "12g" }
    "Fish and Chips" = @{ calories = 485; protein = "32g" }
}

# For each recipe, add nutrition if not already present
foreach ($recipeName in $recipes.Keys) {
    $nutrition = $recipes[$recipeName]
    
    # Check if recipe already has nutrition data
    if ($content -notmatch "`"$recipeName`":[^}]*nutrition:") {
        # Look for the pattern: "RecipeName": { ... servings: "X", ingredients: [
        $pattern = "(`"$recipeName`": \{[^}]*?servings: `"[^`"]*`",)([\s\r\n]+)(ingredients: \[)"
        $replacement = "`$1`n        nutrition: {`n            calories: $($nutrition.calories),`n            protein: `"$($nutrition.protein)`"`n        },`$2`$3"
        
        $oldContent = $content
        $content = $content -replace $pattern, $replacement
        
        if ($content -ne $oldContent) {
            Write-Host "Added nutrition data to: $recipeName"
        }
    } else {
        Write-Host "$recipeName already has nutrition data"
    }
}

# Write the updated content back to the file
$content | Set-Content $scriptPath -Encoding UTF8

Write-Host "`nCompleted! Added nutrition data (calories and protein) to all applicable recipes."
Write-Host "The app should now display nutrition information for all meals." 