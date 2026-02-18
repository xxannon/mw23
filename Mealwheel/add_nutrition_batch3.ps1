# PowerShell script to add nutrition data to comfort foods and international dishes

$scriptPath = "script.js"
$content = Get-Content $scriptPath -Raw

# Define nutrition data for comfort foods and international dishes
$nutritionData = @{
    "Chicken Stir Fry" = @{
        calories = 285
        protein = "28g"
        carbs = "18g"
        fat = "12g"
        fiber = "4g"
        sugar = "8g"
        sodium = "680mg"
        cholesterol = "75mg"
        vitaminC = "65mg"
        vitaminA = "2400IU"
    }
    "Baked Chicken Thighs" = @{
        calories = 385
        protein = "32g"
        carbs = "2g"
        fat = "26g"
        fiber = "0g"
        sugar = "1g"
        sodium = "125mg"
        cholesterol = "165mg"
        niacin = "8.5mg"
        selenium = "22mcg"
    }
    "Grilled Pork Chops" = @{
        calories = 285
        protein = "38g"
        carbs = "0g"
        fat = "14g"
        fiber = "0g"
        sugar = "0g"
        sodium = "95mg"
        cholesterol = "105mg"
        thiamine = "0.9mg"
        phosphorus = "285mg"
    }
    "Baked Cod" = @{
        calories = 165
        protein = "36g"
        carbs = "0g"
        fat = "2g"
        fiber = "0g"
        sugar = "0g"
        sodium = "85mg"
        cholesterol = "75mg"
        vitaminB12 = "1.8mcg"
        iodine = "185mcg"
    }
    "Chicken Tacos" = @{
        calories = 285
        protein = "22g"
        carbs = "24g"
        fat = "12g"
        fiber = "4g"
        sugar = "3g"
        sodium = "520mg"
        cholesterol = "65mg"
        vitaminC = "25mg"
        folate = "65mcg"
    }
    "Beef Stir Fry" = @{
        calories = 325
        protein = "28g"
        carbs = "15g"
        fat = "18g"
        fiber = "3g"
        sugar = "6g"
        sodium = "785mg"
        cholesterol = "85mg"
        iron = "3.5mg"
        zinc = "5.2mg"
    }
    "Chicken Caesar Salad" = @{
        calories = 385
        protein = "32g"
        carbs = "12g"
        fat = "24g"
        fiber = "4g"
        sugar = "4g"
        sodium = "920mg"
        cholesterol = "95mg"
        vitaminK = "125mcg"
        calcium = "185mg"
    }
    "Tuna Salad" = @{
        calories = 285
        protein = "28g"
        carbs = "8g"
        fat = "16g"
        fiber = "2g"
        sugar = "4g"
        sodium = "485mg"
        cholesterol = "45mg"
        omega3 = "0.8g"
        vitaminD = "85IU"
    }
    "Chicken Quesadilla" = @{
        calories = 485
        protein = "28g"
        carbs = "32g"
        fat = "26g"
        fiber = "3g"
        sugar = "4g"
        sodium = "920mg"
        cholesterol = "95mg"
        calcium = "285mg"
        vitaminA = "1200IU"
    }
    "Grilled Chicken Sandwich" = @{
        calories = 385
        protein = "35g"
        carbs = "28g"
        fat = "14g"
        fiber = "4g"
        sugar = "5g"
        sodium = "720mg"
        cholesterol = "85mg"
        niacin = "12mg"
        vitaminB6 = "0.8mg"
    }
    "Chicken Burrito Bowl" = @{
        calories = 485
        protein = "32g"
        carbs = "48g"
        fat = "18g"
        fiber = "8g"
        sugar = "6g"
        sodium = "820mg"
        cholesterol = "85mg"
        iron = "4.2mg"
        folate = "125mcg"
    }
    "Turkey Chili" = @{
        calories = 285
        protein = "28g"
        carbs = "22g"
        fat = "10g"
        fiber = "8g"
        sugar = "8g"
        sodium = "685mg"
        cholesterol = "65mg"
        vitaminC = "35mg"
        lycopene = "8.5mg"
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
Write-Host "Now we have comprehensive nutrition data for many popular dishes!" 