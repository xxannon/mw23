# PowerShell script to add nutrition data to multiple recipes

$scriptPath = "script.js"
$content = Get-Content $scriptPath -Raw

# Define nutrition data for various recipes
$nutritionData = @{
    "Beef and Broccoli" = @{
        calories = 320
        protein = "26g"
        carbs = "12g"
        fat = "18g"
        fiber = "4g"
        sugar = "6g"
        sodium = "890mg"
        cholesterol = "75mg"
        vitaminC = "90mg"
        iron = "3.2mg"
    }
    "Chicken Fried Rice" = @{
        calories = 285
        protein = "22g"
        carbs = "28g"
        fat = "10g"
        fiber = "2g"
        sugar = "3g"
        sodium = "720mg"
        cholesterol = "85mg"
        vitaminA = "2100IU"
        niacin = "8mg"
    }
    "Pork Tenderloin" = @{
        calories = 295
        protein = "42g"
        carbs = "4g"
        fat = "12g"
        fiber = "0g"
        sugar = "3g"
        sodium = "95mg"
        cholesterol = "105mg"
        vitaminB6 = "1.2mg"
        thiamine = "1.1mg"
    }
    "Shrimp Scampi" = @{
        calories = 385
        protein = "28g"
        carbs = "42g"
        fat = "12g"
        fiber = "2g"
        sugar = "3g"
        sodium = "650mg"
        cholesterol = "185mg"
        omega3 = "0.4g"
        selenium = "48mcg"
    }
    "Stuffed Bell Peppers" = @{
        calories = 265
        protein = "18g"
        carbs = "22g"
        fat = "12g"
        fiber = "5g"
        sugar = "8g"
        sodium = "485mg"
        cholesterol = "55mg"
        vitaminC = "120mg"
        vitaminA = "3200IU"
    }
    "Hamburger and Fries" = @{
        calories = 685
        protein = "28g"
        carbs = "52g"
        fat = "42g"
        fiber = "6g"
        sugar = "8g"
        sodium = "1250mg"
        cholesterol = "85mg"
        vitaminB12 = "2.8mcg"
        iron = "4.5mg"
    }
    "Pizza Margherita" = @{
        calories = 295
        protein = "12g"
        carbs = "36g"
        fat = "12g"
        fiber = "3g"
        sugar = "6g"
        sodium = "720mg"
        cholesterol = "25mg"
        calcium = "180mg"
        vitaminC = "15mg"
    }
    "Fish and Chips" = @{
        calories = 485
        protein = "32g"
        carbs = "38g"
        fat = "24g"
        fiber = "4g"
        sugar = "2g"
        sodium = "890mg"
        cholesterol = "95mg"
        omega3 = "1.2g"
        vitaminB6 = "0.8mg"
    }
    "Chicken Noodle Soup" = @{
        calories = 185
        protein = "14g"
        carbs = "18g"
        fat = "6g"
        fiber = "2g"
        sugar = "4g"
        sodium = "950mg"
        cholesterol = "45mg"
        vitaminA = "1800IU"
        niacin = "6mg"
    }
    "Spaghetti and Meatballs" = @{
        calories = 425
        protein = "22g"
        carbs = "48g"
        fat = "16g"
        fiber = "4g"
        sugar = "8g"
        sodium = "785mg"
        cholesterol = "65mg"
        iron = "3.8mg"
        vitaminB12 = "1.5mcg"
    }
}

# Function to add nutrition data to a recipe
function Add-NutritionToRecipe($recipeName, $nutrition) {
    $recipePattern = "`"$recipeName`": \{"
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

Write-Host "Added nutrition data to $($nutritionData.Count) recipes"
Write-Host "Recipes now include comprehensive nutrition information" 