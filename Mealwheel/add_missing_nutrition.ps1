# PowerShell script to add nutrition data to recipes missing it

$scriptPath = "script.js"
$content = Get-Content $scriptPath -Raw

# Define nutrition data for recipes that are missing it
$nutritionData = @{
    "Spaghetti Marinara" = @{
        calories = 285
        protein = "12g"
        carbs = "56g"
        fat = "4g"
        fiber = "6g"
        sugar = "8g"
        sodium = "485mg"
        cholesterol = "0mg"
        vitaminC = "15mg"
        iron = "2.8mg"
    }
    "Veggie Stir Fry" = @{
        calories = 165
        protein = "8g"
        carbs = "28g"
        fat = "6g"
        fiber = "8g"
        sugar = "12g"
        sodium = "485mg"
        cholesterol = "0mg"
        vitaminA = "3500IU"
        vitaminC = "85mg"
    }
    "Rice Bowl" = @{
        calories = 385
        protein = "14g"
        carbs = "68g"
        fat = "8g"
        fiber = "6g"
        sugar = "4g"
        sodium = "420mg"
        cholesterol = "0mg"
        magnesium = "85mg"
        folate = "125mcg"
    }
    "Baked Salmon" = @{
        calories = 367
        protein = "39g"
        carbs = "3g"
        fat = "22g"
        fiber = "1g"
        sugar = "2g"
        sodium = "98mg"
        cholesterol = "94mg"
        omega3 = "1.8g"
        vitaminD = "645IU"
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
    "Taco Tuesday" = @{
        calories = 385
        protein = "22g"
        carbs = "32g"
        fat = "18g"
        fiber = "6g"
        sugar = "4g"
        sodium = "720mg"
        cholesterol = "65mg"
        vitaminA = "1800IU"
        iron = "3.2mg"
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
    "Pancakes" = @{
        calories = 285
        protein = "8g"
        carbs = "48g"
        fat = "6g"
        fiber = "2g"
        sugar = "12g"
        sodium = "485mg"
        cholesterol = "55mg"
        calcium = "185mg"
        riboflavin = "0.4mg"
    }
    "French Toast" = @{
        calories = 325
        protein = "12g"
        carbs = "42g"
        fat = "12g"
        fiber = "3g"
        sugar = "18g"
        sodium = "385mg"
        cholesterol = "185mg"
        vitaminA = "1200IU"
        calcium = "165mg"
    }
    "Burrito Bowl" = @{
        calories = 485
        protein = "28g"
        carbs = "52g"
        fat = "18g"
        fiber = "12g"
        sugar = "8g"
        sodium = "680mg"
        cholesterol = "65mg"
        iron = "4.2mg"
        folate = "185mcg"
    }
    "Meatloaf" = @{
        calories = 285
        protein = "22g"
        carbs = "18g"
        fat = "14g"
        fiber = "2g"
        sugar = "6g"
        sodium = "620mg"
        cholesterol = "85mg"
        iron = "3.2mg"
        vitaminB12 = "2.1mcg"
    }
    "BBQ Ribs" = @{
        calories = 485
        protein = "32g"
        carbs = "8g"
        fat = "36g"
        fiber = "0g"
        sugar = "6g"
        sodium = "785mg"
        cholesterol = "125mg"
        zinc = "4.8mg"
        niacin = "8.5mg"
    }
    "Lasagna" = @{
        calories = 385
        protein = "24g"
        carbs = "28g"
        fat = "20g"
        fiber = "3g"
        sugar = "8g"
        sodium = "920mg"
        cholesterol = "85mg"
        calcium = "285mg"
        vitaminA = "1850IU"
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
    "Chicken Marsala" = @{
        calories = 385
        protein = "32g"
        carbs = "12g"
        fat = "22g"
        fiber = "2g"
        sugar = "8g"
        sodium = "685mg"
        cholesterol = "95mg"
        niacin = "10mg"
        selenium = "28mcg"
    }
    "Honey Garlic Chicken" = @{
        calories = 385
        protein = "28g"
        carbs = "24g"
        fat = "18g"
        fiber = "1g"
        sugar = "20g"
        sodium = "785mg"
        cholesterol = "95mg"
        vitaminB6 = "0.9mg"
        niacin = "9mg"
    }
    "Beef Tacos" = @{
        calories = 285
        protein = "18g"
        carbs = "22g"
        fat = "14g"
        fiber = "4g"
        sugar = "3g"
        sodium = "520mg"
        cholesterol = "55mg"
        iron = "2.8mg"
        vitaminA = "1200IU"
    }
    "Pork Fried Rice" = @{
        calories = 285
        protein = "16g"
        carbs = "32g"
        fat = "12g"
        fiber = "2g"
        sugar = "4g"
        sodium = "785mg"
        cholesterol = "75mg"
        thiamine = "0.8mg"
        niacin = "6mg"
    }
    "Beef Stroganoff" = @{
        calories = 485
        protein = "28g"
        carbs = "32g"
        fat = "28g"
        fiber = "3g"
        sugar = "8g"
        sodium = "920mg"
        cholesterol = "125mg"
        iron = "4.2mg"
        calcium = "185mg"
    }
    "Chicken Alfredo" = @{
        calories = 585
        protein = "32g"
        carbs = "42g"
        fat = "32g"
        fiber = "3g"
        sugar = "6g"
        sodium = "1120mg"
        cholesterol = "165mg"
        calcium = "285mg"
        niacin = "12mg"
    }
    "Fish Tacos" = @{
        calories = 285
        protein = "22g"
        carbs = "28g"
        fat = "12g"
        fiber = "4g"
        sugar = "5g"
        sodium = "485mg"
        cholesterol = "65mg"
        omega3 = "0.8g"
        vitaminC = "25mg"
    }
    "Chicken Breast with Rice" = @{
        calories = 385
        protein = "35g"
        carbs = "42g"
        fat = "6g"
        fiber = "3g"
        sugar = "2g"
        sodium = "285mg"
        cholesterol = "85mg"
        niacin = "14mg"
        selenium = "32mcg"
    }
    "Turkey Meatballs" = @{
        calories = 245
        protein = "28g"
        carbs = "8g"
        fat = "11g"
        fiber = "2g"
        sugar = "4g"
        sodium = "485mg"
        cholesterol = "95mg"
        vitaminB6 = "0.8mg"
        niacin = "12mg"
    }
    "Grilled Chicken Salad" = @{
        calories = 285
        protein = "32g"
        carbs = "14g"
        fat = "12g"
        fiber = "6g"
        sugar = "8g"
        sodium = "385mg"
        cholesterol = "85mg"
        vitaminA = "4200IU"
        vitaminC = "65mg"
    }
    "Chicken and Broccoli" = @{
        calories = 285
        protein = "32g"
        carbs = "18g"
        fat = "10g"
        fiber = "6g"
        sugar = "6g"
        sodium = "485mg"
        cholesterol = "85mg"
        vitaminC = "125mg"
        vitaminK = "185mcg"
    }
    "Tuna Steak" = @{
        calories = 285
        protein = "42g"
        carbs = "0g"
        fat = "12g"
        fiber = "0g"
        sugar = "0g"
        sodium = "65mg"
        cholesterol = "85mg"
        omega3 = "1.6g"
        selenium = "125mcg"
    }
    "Chicken Caesar Wrap" = @{
        calories = 385
        protein = "28g"
        carbs = "32g"
        fat = "18g"
        fiber = "4g"
        sugar = "4g"
        sodium = "920mg"
        cholesterol = "85mg"
        calcium = "185mg"
        vitaminK = "85mcg"
    }
    "Ice Cream" = @{
        calories = 285
        protein = "6g"
        carbs = "32g"
        fat = "14g"
        fiber = "0g"
        sugar = "28g"
        sodium = "85mg"
        cholesterol = "65mg"
        calcium = "185mg"
        riboflavin = "0.3mg"
    }
    "Chocolate Cake" = @{
        calories = 485
        protein = "8g"
        carbs = "68g"
        fat = "22g"
        fiber = "4g"
        sugar = "52g"
        sodium = "385mg"
        cholesterol = "85mg"
        iron = "2.8mg"
        magnesium = "85mg"
    }
    "Apple Pie" = @{
        calories = 385
        protein = "4g"
        carbs = "58g"
        fat = "16g"
        fiber = "3g"
        sugar = "42g"
        sodium = "285mg"
        cholesterol = "25mg"
        vitaminA = "285IU"
        vitaminC = "8mg"
    }
    "Cookies" = @{
        calories = 185
        protein = "3g"
        carbs = "28g"
        fat = "8g"
        fiber = "1g"
        sugar = "18g"
        sodium = "165mg"
        cholesterol = "25mg"
        calcium = "25mg"
        iron = "1.2mg"
    }
    "Brownies" = @{
        calories = 285
        protein = "4g"
        carbs = "42g"
        fat = "12g"
        fiber = "3g"
        sugar = "32g"
        sodium = "185mg"
        cholesterol = "45mg"
        iron = "2.2mg"
        magnesium = "65mg"
    }
    "Cheesecake" = @{
        calories = 485
        protein = "8g"
        carbs = "38g"
        fat = "32g"
        fiber = "1g"
        sugar = "32g"
        sodium = "385mg"
        cholesterol = "185mg"
        calcium = "185mg"
        vitaminA = "1200IU"
    }
    "Tiramisu" = @{
        calories = 385
        protein = "6g"
        carbs = "32g"
        fat = "24g"
        fiber = "1g"
        sugar = "24g"
        sodium = "85mg"
        cholesterol = "125mg"
        calcium = "125mg"
        riboflavin = "0.2mg"
    }
    "Caesar Salad" = @{
        calories = 185
        protein = "8g"
        carbs = "12g"
        fat = "12g"
        fiber = "4g"
        sugar = "4g"
        sodium = "685mg"
        cholesterol = "25mg"
        vitaminK = "185mcg"
        calcium = "125mg"
    }
    "Greek Salad" = @{
        calories = 285
        protein = "8g"
        carbs = "18g"
        fat = "22g"
        fiber = "6g"
        sugar = "12g"
        sodium = "785mg"
        cholesterol = "25mg"
        vitaminC = "45mg"
        vitaminK = "125mcg"
    }
    "Caprese Salad" = @{
        calories = 285
        protein = "14g"
        carbs = "12g"
        fat = "22g"
        fiber = "2g"
        sugar = "8g"
        sodium = "485mg"
        cholesterol = "45mg"
        calcium = "285mg"
        vitaminC = "25mg"
    }
    "Spinach Salad" = @{
        calories = 185
        protein = "6g"
        carbs = "14g"
        fat = "12g"
        fiber = "4g"
        sugar = "6g"
        sodium = "285mg"
        cholesterol = "125mg"
        iron = "3.2mg"
        folate = "185mcg"
    }
    "Fruit Salad" = @{
        calories = 125
        protein = "2g"
        carbs = "32g"
        fat = "1g"
        fiber = "4g"
        sugar = "24g"
        sodium = "5mg"
        cholesterol = "0mg"
        vitaminC = "85mg"
        potassium = "485mg"
    }
    "Garlic Bread" = @{
        calories = 185
        protein = "5g"
        carbs = "28g"
        fat = "6g"
        fiber = "2g"
        sugar = "2g"
        sodium = "385mg"
        cholesterol = "15mg"
        thiamine = "0.4mg"
        folate = "85mcg"
    }
    "Mashed Potatoes" = @{
        calories = 185
        protein = "4g"
        carbs = "32g"
        fat = "4g"
        fiber = "3g"
        sugar = "3g"
        sodium = "285mg"
        cholesterol = "15mg"
        potassium = "485mg"
        vitaminC = "18mg"
    }
    "French Fries" = @{
        calories = 285
        protein = "4g"
        carbs = "42g"
        fat = "12g"
        fiber = "4g"
        sugar = "2g"
        sodium = "485mg"
        cholesterol = "0mg"
        potassium = "585mg"
        vitaminC = "12mg"
    }
    "Onion Rings" = @{
        calories = 285
        protein = "4g"
        carbs = "32g"
        fat = "16g"
        fiber = "2g"
        sugar = "4g"
        sodium = "485mg"
        cholesterol = "25mg"
        vitaminC = "8mg"
        calcium = "85mg"
    }
    "Chicken Wings" = @{
        calories = 385
        protein = "28g"
        carbs = "2g"
        fat = "28g"
        fiber = "0g"
        sugar = "0g"
        sodium = "685mg"
        cholesterol = "125mg"
        niacin = "8.5mg"
        selenium = "18mcg"
    }
    "Nachos" = @{
        calories = 485
        protein = "18g"
        carbs = "42g"
        fat = "28g"
        fiber = "6g"
        sugar = "4g"
        sodium = "1120mg"
        cholesterol = "65mg"
        calcium = "285mg"
        vitaminA = "1200IU"
    }
    "Quesadilla" = @{
        calories = 385
        protein = "18g"
        carbs = "32g"
        fat = "22g"
        fiber = "3g"
        sugar = "4g"
        sodium = "785mg"
        cholesterol = "65mg"
        calcium = "285mg"
        vitaminA = "1200IU"
    }
    "Guacamole" = @{
        calories = 185
        protein = "3g"
        carbs = "12g"
        fat = "16g"
        fiber = "8g"
        sugar = "2g"
        sodium = "285mg"
        cholesterol = "0mg"
        potassium = "685mg"
        vitaminK = "32mcg"
    }
    "Hummus" = @{
        calories = 185
        protein = "8g"
        carbs = "22g"
        fat = "8g"
        fiber = "6g"
        sugar = "2g"
        sodium = "385mg"
        cholesterol = "0mg"
        folate = "85mcg"
        iron = "2.2mg"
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
foreach ($recipe in $nutritionData.Keys) {
    Write-Host "Adding nutrition data for: $recipe"
    $content = Add-NutritionToRecipe $recipe $nutritionData[$recipe]
}

# Write the updated content back to the file
$content | Set-Content $scriptPath -Encoding UTF8

Write-Host "Nutrition data added successfully to all recipes!"
Write-Host "Added nutrition information for $($nutritionData.Count) recipes." 