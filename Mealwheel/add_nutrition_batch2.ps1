# PowerShell script to add nutrition data to more healthy recipes

$scriptPath = "script.js"
$content = Get-Content $scriptPath -Raw

# Define nutrition data for more healthy/high-protein recipes
$nutritionData = @{
    "Quinoa Power Bowl" = @{
        calories = 385
        protein = "18g"
        carbs = "52g"
        fat = "12g"
        fiber = "8g"
        sugar = "6g"
        sodium = "320mg"
        cholesterol = "0mg"
        iron = "4.2mg"
        magnesium = "118mg"
    }
    "Greek Chicken Bowl" = @{
        calories = 425
        protein = "38g"
        carbs = "28g"
        fat = "18g"
        fiber = "6g"
        sugar = "8g"
        sodium = "680mg"
        cholesterol = "95mg"
        vitaminB6 = "1.1mg"
        calcium = "150mg"
    }
    "Protein Smoothie Bowl" = @{
        calories = 285
        protein = "32g"
        carbs = "24g"
        fat = "8g"
        fiber = "6g"
        sugar = "18g"
        sodium = "125mg"
        cholesterol = "5mg"
        vitaminC = "45mg"
        potassium = "680mg"
    }
    "Egg White Omelet" = @{
        calories = 165
        protein = "22g"
        carbs = "8g"
        fat = "5g"
        fiber = "3g"
        sugar = "5g"
        sodium = "385mg"
        cholesterol = "0mg"
        folate = "85mcg"
        vitaminD = "25IU"
    }
    "Turkey Burger" = @{
        calories = 285
        protein = "32g"
        carbs = "18g"
        fat = "10g"
        fiber = "4g"
        sugar = "4g"
        sodium = "520mg"
        cholesterol = "85mg"
        niacin = "12mg"
        selenium = "28mcg"
    }
    "Baked Salmon Fillet" = @{
        calories = 285
        protein = "42g"
        carbs = "2g"
        fat = "12g"
        fiber = "0g"
        sugar = "1g"
        sodium = "85mg"
        cholesterol = "85mg"
        omega3 = "2.2g"
        vitaminD = "685IU"
    }
    "Grilled Tilapia" = @{
        calories = 185
        protein = "38g"
        carbs = "0g"
        fat = "4g"
        fiber = "0g"
        sugar = "0g"
        sodium = "65mg"
        cholesterol = "85mg"
        selenium = "42mcg"
        phosphorus = "285mg"
    }
    "Turkey and Avocado Wrap" = @{
        calories = 385
        protein = "28g"
        carbs = "32g"
        fat = "18g"
        fiber = "8g"
        sugar = "4g"
        sodium = "720mg"
        cholesterol = "65mg"
        vitaminK = "85mcg"
        folate = "125mcg"
    }
    "Lean Beef Patties" = @{
        calories = 245
        protein = "35g"
        carbs = "0g"
        fat = "11g"
        fiber = "0g"
        sugar = "0g"
        sodium = "85mg"
        cholesterol = "95mg"
        iron = "3.8mg"
        zinc = "6.2mg"
    }
    "Protein Pancakes" = @{
        calories = 285
        protein = "28g"
        carbs = "22g"
        fat = "8g"
        fiber = "4g"
        sugar = "6g"
        sodium = "385mg"
        cholesterol = "185mg"
        vitaminB12 = "1.2mcg"
        riboflavin = "0.8mg"
    }
}

# Function to add nutrition data to a recipe
function Add-NutritionToRecipe($recipeName, $nutrition) {
    $nutritionJson = "        nutrition: {`n"
    
    foreach ($key in $nutrition.Keys) {
        if ($nutrition[$key] -is [int]) {
            $nutritionJson += "            $key`: $($nutrition[$key]),`n"
        } else {
            $nutritionJson += "            $key`: `"$($nutrition[$key])`",`n"
        }
    }
    
    # Remove the last comma and newline, then close the nutrition object
    $nutritionJson = $nutritionJson.TrimEnd(",`n") + "`n        },"
    
    # Find the recipe and add nutrition after the servings line
    $servingsPattern = "(`"$recipeName`": \{[^}]*?servings: `"[^`"]*`",)"
    $replacement = "`$1`n$nutritionJson"
    
    return $content -replace $servingsPattern, $replacement
}

# Add nutrition data to each recipe
foreach ($recipeName in $nutritionData.Keys) {
    Write-Host "Adding nutrition data for: $recipeName"
    $content = Add-NutritionToRecipe $recipeName $nutritionData[$recipeName]
}

# Write the updated content back to the file
Set-Content -Path $scriptPath -Value $content -Encoding UTF8

Write-Host "Added nutrition data to $($nutritionData.Count) more recipes"
Write-Host "Total recipes with nutrition data is growing!" 