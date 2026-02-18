# ADD POPULAR RECIPES BATCH - Reduce fallback recipes
$content = Get-Content "script.js" -Raw
Write-Host "🍳 ADDING 15 MORE POPULAR RECIPES! 🍳"

# Find the recipeDatabase end point
$recipeDbEnd = $content.IndexOf('};' + "`n" + "`n" + '// Meal data for different categories')

if ($recipeDbEnd -eq -1) {
    Write-Host "❌ Could not find insertion point!"
    exit 1
}

# Add 15 popular recipes that commonly appear
$newRecipes = @'
,
    "Spaghetti and Meatballs": {
        prepTime: "20 mins",
        cookTime: "30 mins",
        difficulty: "Medium",
        servings: "6",
        ingredients: ["1 lb spaghetti", "1 lb ground beef", "1 egg", "1/2 cup breadcrumbs", "Marinara sauce", "Parmesan cheese", "Garlic", "Onion"],
        instructions: ["Mix ground beef, egg, breadcrumbs for meatballs.", "Brown meatballs in large skillet.", "Add marinara sauce and simmer 20 minutes.", "Cook spaghetti until al dente.", "Serve meatballs over spaghetti with Parmesan."]
    },
    "Chicken Parmesan": {
        prepTime: "15 mins",
        cookTime: "25 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: ["4 chicken breasts", "2 cups breadcrumbs", "1 cup flour", "2 eggs", "Marinara sauce", "Mozzarella cheese", "Parmesan cheese"],
        instructions: ["Pound chicken thin.", "Bread with flour, egg, breadcrumbs.", "Pan fry until golden.", "Top with sauce and cheese.", "Bake until cheese melts."]
    },
    "Beef Tacos": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["1 lb ground beef", "Taco shells", "Lettuce", "Tomatoes", "Cheese", "Sour cream", "Taco seasoning"],
        instructions: ["Brown ground beef with taco seasoning.", "Warm taco shells.", "Fill shells with beef.", "Top with lettuce, tomatoes, cheese, sour cream."]
    },
    "Fried Chicken": {
        prepTime: "30 mins",
        cookTime: "20 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: ["1 whole chicken cut up", "2 cups flour", "Buttermilk", "Seasonings", "Oil for frying"],
        instructions: ["Soak chicken in buttermilk 1 hour.", "Season flour with spices.", "Dredge chicken in seasoned flour.", "Fry in 350°F oil until golden.", "Cook to 165°F internal temp."]
    },
    "BBQ Ribs": {
        prepTime: "15 mins",
        cookTime: "3 hours",
        difficulty: "Medium",
        servings: "4",
        ingredients: ["2 racks baby back ribs", "BBQ rub", "BBQ sauce", "Apple juice"],
        instructions: ["Season ribs with dry rub.", "Wrap in foil with apple juice.", "Bake at 275°F for 2.5 hours.", "Unwrap, brush with BBQ sauce.", "Grill or broil 10 minutes."]
    },
    "Lasagna": {
        prepTime: "30 mins",
        cookTime: "45 mins",
        difficulty: "Medium",
        servings: "8",
        ingredients: ["Lasagna noodles", "Ground beef", "Marinara sauce", "Ricotta cheese", "Mozzarella cheese", "Parmesan cheese"],
        instructions: ["Cook noodles and brown beef.", "Layer noodles, meat sauce, cheeses.", "Repeat layers twice.", "Top with mozzarella.", "Bake at 375°F for 45 minutes."]
    },
    "Fish and Chips": {
        prepTime: "20 mins",
        cookTime: "15 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: ["White fish fillets", "Potatoes", "Beer batter mix", "Oil for frying", "Malt vinegar"],
        instructions: ["Cut potatoes into thick chips.", "Make beer batter.", "Fry chips until golden.", "Dip fish in batter and fry.", "Serve with malt vinegar."]
    },
    "Chicken Noodle Soup": {
        prepTime: "15 mins",
        cookTime: "30 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: ["Chicken breast", "Egg noodles", "Carrots", "Celery", "Onion", "Chicken broth", "Herbs"],
        instructions: ["Sauté vegetables in pot.", "Add chicken broth and bring to boil.", "Add chicken and simmer 15 minutes.", "Add noodles and cook until tender.", "Season with herbs."]
    },
    "Pancakes": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["2 cups flour", "2 tbsp sugar", "2 tsp baking powder", "1 tsp salt", "2 eggs", "1 3/4 cups milk", "1/4 cup melted butter"],
        instructions: ["Mix dry ingredients.", "Whisk wet ingredients separately.", "Combine wet and dry ingredients.", "Cook on hot griddle until bubbles form.", "Flip and cook until golden."]
    },
    "French Toast": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["8 thick bread slices", "4 eggs", "1/2 cup milk", "2 tbsp sugar", "1 tsp vanilla", "Cinnamon", "Butter"],
        instructions: ["Whisk eggs, milk, sugar, vanilla, cinnamon.", "Heat butter in skillet.", "Dip bread in egg mixture.", "Cook 2-3 minutes per side until golden.", "Serve with syrup."]
    },
    "Meatloaf": {
        prepTime: "15 mins",
        cookTime: "60 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: ["2 lbs ground beef", "1 cup breadcrumbs", "2 eggs", "1 onion", "Ketchup", "Worcestershire sauce"],
        instructions: ["Mix beef, breadcrumbs, eggs, diced onion.", "Form into loaf shape.", "Top with ketchup.", "Bake at 350°F for 1 hour.", "Let rest 10 minutes before slicing."]
    },
    "Chicken Alfredo": {
        prepTime: "15 mins",
        cookTime: "20 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: ["Fettuccine pasta", "Chicken breast", "Heavy cream", "Parmesan cheese", "Butter", "Garlic"],
        instructions: ["Cook pasta and set aside.", "Sauté chicken until cooked through.", "Make alfredo sauce with cream, butter, garlic.", "Add Parmesan until melted.", "Toss pasta with chicken and sauce."]
    },
    "Pot Roast": {
        prepTime: "20 mins",
        cookTime: "3 hours",
        difficulty: "Easy",
        servings: "6",
        ingredients: ["3 lb chuck roast", "Potatoes", "Carrots", "Onion", "Beef broth", "Seasonings"],
        instructions: ["Sear roast on all sides.", "Add vegetables and broth to pot.", "Cover and cook at 325°F for 3 hours.", "Check for tenderness.", "Slice and serve with vegetables."]
    },
    "Steak Dinner": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Medium",
        servings: "2",
        ingredients: ["2 ribeye steaks", "Salt", "Pepper", "Butter", "Garlic", "Fresh herbs"],
        instructions: ["Let steaks come to room temperature.", "Season with salt and pepper.", "Sear in hot pan 3-4 minutes per side.", "Add butter, garlic, herbs to pan.", "Baste steaks and rest 5 minutes."]
    },
    "Buffalo Wings": {
        prepTime: "10 mins",
        cookTime: "45 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: ["2 lbs chicken wings", "1/2 cup hot sauce", "1/2 cup butter", "Blue cheese dressing", "Celery sticks"],
        instructions: ["Bake wings at 425°F for 45 minutes.", "Melt butter and mix with hot sauce.", "Toss cooked wings in sauce.", "Serve with blue cheese and celery."]
    }
'@

$newContent = $content.Substring(0, $recipeDbEnd) + $newRecipes + "`n" + $content.Substring($recipeDbEnd)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ SUCCESS! Added 15 more popular recipes!"
Write-Host "✅ Total recipes now: ~55 detailed recipes"
Write-Host "✅ Fewer fallback recipes should appear!"
Write-Host ""
Write-Host "🎯 Test the app - much better coverage now!" 