# Script to add nutrition data to more recipes
$scriptPath = "script.js"
$content = Get-Content $scriptPath -Raw

# Additional recipes to add nutrition data to
$additionalRecipes = @{
    "Taco Tuesday" = @{ calories = 385; protein = "22g" }
    "Pancakes" = @{ calories = 285; protein = "8g" }
    "French Toast" = @{ calories = 325; protein = "12g" }
    "Spaghetti and Meatballs" = @{ calories = 425; protein = "22g" }
    "Burrito Bowl" = @{ calories = 485; protein = "28g" }
    "Meatloaf" = @{ calories = 285; protein = "22g" }
    "BBQ Ribs" = @{ calories = 485; protein = "32g" }
    "Lasagna" = @{ calories = 385; protein = "24g" }
    "Pizza Margherita" = @{ calories = 295; protein = "12g" }
    "Fish and Chips" = @{ calories = 485; protein = "32g" }
    "Ice Cream" = @{ calories = 285; protein = "6g" }
    "Chocolate Cake" = @{ calories = 485; protein = "8g" }
    "Apple Pie" = @{ calories = 385; protein = "4g" }
    "Cookies" = @{ calories = 185; protein = "3g" }
    "Brownies" = @{ calories = 285; protein = "4g" }
    "Cheesecake" = @{ calories = 485; protein = "8g" }
    "Caesar Salad" = @{ calories = 185; protein = "8g" }
    "Greek Salad" = @{ calories = 285; protein = "8g" }
    "Garlic Bread" = @{ calories = 185; protein = "5g" }
    "French Fries" = @{ calories = 285; protein = "4g" }
}

# Add nutrition data to each recipe if not already present
foreach ($recipeName in $additionalRecipes.Keys) {
    $nutrition = $additionalRecipes[$recipeName]
    
    # Check if recipe already has nutrition data
    if ($content -notmatch "`"$recipeName`":[^}]*nutrition:") {
        # Look for the pattern and add nutrition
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

Write-Host "`nCompleted! Added nutrition data to additional recipes."
Write-Host "Your MealWheel app now has calories and protein information for many more meals!" 