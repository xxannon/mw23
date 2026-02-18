# CORRECT RECIPE ADDITION - Add to recipeDatabase before closing brace
$content = Get-Content "script.js" -Raw
Write-Host "🎯 ADDING RECIPES TO THE RIGHT PLACE - recipeDatabase! 🎯"

# Find the EXACT closing brace of recipeDatabase (line 902)
$recipeDbEnd = $content.IndexOf('};' + "`n" + "`n" + '// Meal data for different categories')

if ($recipeDbEnd -eq -1) {
    Write-Host "❌ Could not find recipeDatabase end!"
    exit 1
}

# Add essential popular recipes to recipeDatabase
$newRecipes = @'
,
    "Hamburger and Fries": {
        prepTime: "15 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["1 lb ground beef", "4 hamburger buns", "4 slices cheese", "Lettuce", "Tomato", "Onion", "Fries"],
        instructions: ["Form beef into patties.", "Cook patties 4-5 minutes per side.", "Add cheese in last minute.", "Toast buns.", "Assemble burgers.", "Serve with fries."]
    },
    "Pizza Margherita": {
        prepTime: "20 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Pizza dough", "Marinara sauce", "Fresh mozzarella", "Fresh basil", "Olive oil"],
        instructions: ["Preheat oven to 500°F.", "Roll out dough.", "Add sauce and cheese.", "Bake 12-15 minutes.", "Top with fresh basil."]
    },
    "Chicken Wings": {
        prepTime: "10 mins",
        cookTime: "45 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["2 lbs chicken wings", "Hot sauce", "Butter", "Celery", "Blue cheese dressing"],
        instructions: ["Bake wings at 425°F for 45 minutes.", "Mix hot sauce and butter.", "Toss wings in sauce.", "Serve with celery and blue cheese."]
    },
    "Mac and Cheese": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: ["1 lb macaroni", "Butter", "Flour", "Milk", "Cheddar cheese", "Salt", "Pepper"],
        instructions: ["Cook macaroni.", "Make cheese sauce with butter, flour, milk.", "Add cheese until melted.", "Mix with pasta.", "Serve hot."]
    },
    "Chocolate Chip Cookies": {
        prepTime: "15 mins",
        cookTime: "12 mins",
        difficulty: "Easy",
        servings: "24",
        ingredients: ["Flour", "Butter", "Brown sugar", "Sugar", "Eggs", "Chocolate chips"],
        instructions: ["Cream butter and sugars.", "Beat in eggs.", "Mix in flour.", "Fold in chocolate chips.", "Bake at 375°F for 9-11 minutes."]
    }
'@

$newContent = $content.Substring(0, $recipeDbEnd) + $newRecipes + "`n" + $content.Substring($recipeDbEnd)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ SUCCESS! Added 5 essential recipes to recipeDatabase!"
Write-Host "✅ JavaScript syntax should be perfect now!"
Write-Host "✅ Get Started button should work!"
Write-Host ""
Write-Host "�� Test the app now!" 