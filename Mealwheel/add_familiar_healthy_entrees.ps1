# Add familiar, everyday healthy high-protein entrees that everyone knows
$content = Get-Content "script.js" -Raw
Write-Host "🍗 ADDING FAMILIAR HEALTHY HIGH-PROTEIN DISHES! 🍗"

# Find insertion point (before closing brace of recipeDatabase)
$insertPoint = $content.IndexOf('};' + [Environment]::NewLine + [Environment]::NewLine + '// Meal data for different categories')
if ($insertPoint -eq -1) {
    Write-Host "❌ Could not find insertion point!"
    exit 1
}

# 20 familiar, everyday healthy high-protein recipes
$familiarHealthyEntrees = @'
,
    "Grilled Chicken Breast": {
        prepTime: "10 mins", cookTime: "20 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken breast", "olive oil", "salt", "pepper", "garlic powder"],
        instructions: ["Season chicken with salt, pepper, and garlic powder.", "Brush with olive oil.", "Grill 6-7 mins per side until 165°F internal.", "Let rest 5 mins before slicing.", "Serve with vegetables or salad."]
    },
    "Baked Salmon Fillet": {
        prepTime: "5 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["salmon fillets", "lemon", "olive oil", "salt", "pepper", "dill"],
        instructions: ["Preheat oven to 400°F.", "Season salmon with salt and pepper.", "Drizzle with olive oil and lemon juice.", "Bake 12-15 mins until fish flakes.", "Garnish with fresh dill."]
    },
    "Turkey Burger": {
        prepTime: "10 mins", cookTime: "12 mins", difficulty: "Easy", servings: "4",
        ingredients: ["ground turkey", "whole wheat buns", "lettuce", "tomato", "onion"],
        instructions: ["Form turkey into 4 patties.", "Season with salt and pepper.", "Grill or pan-cook 6 mins per side.", "Cook until 165°F internal temp.", "Serve on buns with vegetables."]
    },
    "Grilled Tilapia": {
        prepTime: "5 mins", cookTime: "8 mins", difficulty: "Easy", servings: "4",
        ingredients: ["tilapia fillets", "lemon", "olive oil", "garlic", "paprika"],
        instructions: ["Season fish with garlic and paprika.", "Brush with olive oil.", "Grill 3-4 mins per side.", "Squeeze lemon over cooked fish.", "Serve immediately."]
    },
    "Chicken Breast with Rice": {
        prepTime: "10 mins", cookTime: "25 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken breast", "brown rice", "vegetables", "chicken broth"],
        instructions: ["Cook brown rice in chicken broth.", "Season and bake chicken at 375°F for 25 mins.", "Steam mixed vegetables.", "Slice chicken and serve over rice.", "Add vegetables on the side."]
    },
    "Baked Cod": {
        prepTime: "5 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["cod fillets", "lemon", "butter", "herbs", "salt", "pepper"],
        instructions: ["Preheat oven to 400°F.", "Place cod in baking dish.", "Top with butter, lemon, and herbs.", "Bake 12-15 mins until flaky.", "Serve with steamed vegetables."]
    },
    "Turkey Meatballs": {
        prepTime: "15 mins", cookTime: "20 mins", difficulty: "Easy", servings: "4",
        ingredients: ["ground turkey", "breadcrumbs", "egg", "garlic", "Italian seasoning"],
        instructions: ["Mix turkey with breadcrumbs, egg, and seasonings.", "Form into meatballs.", "Bake at 375°F for 18-20 mins.", "Serve with marinara sauce.", "Great over pasta or with vegetables."]
    },
    "Grilled Pork Chops": {
        prepTime: "5 mins", cookTime: "12 mins", difficulty: "Easy", servings: "4",
        ingredients: ["pork chops", "olive oil", "salt", "pepper", "garlic powder"],
        instructions: ["Season pork chops with salt, pepper, garlic.", "Brush with olive oil.", "Grill 5-6 mins per side.", "Cook to 145°F internal temp.", "Let rest before serving."]
    },
    "Chicken Stir Fry": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken strips", "mixed vegetables", "soy sauce", "garlic", "ginger"],
        instructions: ["Heat oil in large pan or wok.", "Cook chicken strips until done.", "Add vegetables and stir-fry 3-4 mins.", "Season with soy sauce, garlic, ginger.", "Serve over rice."]
    },
    "Baked Chicken Thighs": {
        prepTime: "5 mins", cookTime: "35 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken thighs", "olive oil", "seasonings", "vegetables"],
        instructions: ["Preheat oven to 425°F.", "Season chicken with your favorite spices.", "Bake 30-35 mins until 165°F.", "Add vegetables to pan last 20 mins.", "Crispy skin and juicy meat."]
    },
    "Tuna Steak": {
        prepTime: "5 mins", cookTime: "6 mins", difficulty: "Medium", servings: "4",
        ingredients: ["tuna steaks", "soy sauce", "sesame oil", "black pepper"],
        instructions: ["Season tuna with pepper.", "Heat pan very hot.", "Sear 2-3 mins per side for medium-rare.", "Brush with soy sauce and sesame oil.", "Slice and serve immediately."]
    },
    "Lean Beef Patties": {
        prepTime: "10 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["lean ground beef", "onion", "salt", "pepper", "Worcestershire sauce"],
        instructions: ["Mix beef with diced onion and seasonings.", "Form into patties.", "Cook in pan 4-5 mins per side.", "Don't press down while cooking.", "Serve with salad or vegetables."]
    },
    "Chicken Caesar Wrap": {
        prepTime: "15 mins", cookTime: "0 mins", difficulty: "Easy", servings: "4",
        ingredients: ["grilled chicken", "whole wheat tortillas", "romaine lettuce", "caesar dressing", "parmesan"],
        instructions: ["Slice grilled chicken breast.", "Lay out tortillas.", "Add lettuce, chicken, and dressing.", "Sprinkle with parmesan cheese.", "Roll up tightly and slice in half."]
    },
    "Shrimp Scampi": {
        prepTime: "10 mins", cookTime: "8 mins", difficulty: "Easy", servings: "4",
        ingredients: ["large shrimp", "garlic", "butter", "white wine", "lemon", "parsley"],
        instructions: ["Sauté garlic in butter.", "Add shrimp and cook 2-3 mins per side.", "Add wine and lemon juice.", "Cook 1 more minute.", "Garnish with parsley."]
    },
    "Protein Smoothie Bowl": {
        prepTime: "10 mins", cookTime: "0 mins", difficulty: "Easy", servings: "2",
        ingredients: ["protein powder", "frozen berries", "banana", "almond milk", "granola"],
        instructions: ["Blend protein powder with frozen fruit and milk.", "Pour into bowl.", "Top with fresh fruit and granola.", "Add nuts or seeds for crunch.", "Eat immediately."]
    },
    "Egg White Omelet": {
        prepTime: "5 mins", cookTime: "5 mins", difficulty: "Easy", servings: "1",
        ingredients: ["egg whites", "vegetables", "low-fat cheese", "cooking spray"],
        instructions: ["Spray pan with cooking spray.", "Pour in egg whites.", "Add vegetables to one half.", "Cook until set, about 3 mins.", "Fold over and add cheese."]
    },
    "Grilled Chicken Salad": {
        prepTime: "15 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken breast", "mixed greens", "tomatoes", "cucumber", "healthy dressing"],
        instructions: ["Grill chicken breast until done.", "Slice chicken.", "Arrange greens in bowls.", "Top with chicken and vegetables.", "Drizzle with dressing."]
    },
    "Turkey and Avocado Wrap": {
        prepTime: "10 mins", cookTime: "0 mins", difficulty: "Easy", servings: "2",
        ingredients: ["sliced turkey", "whole wheat tortilla", "avocado", "lettuce", "tomato"],
        instructions: ["Mash avocado slightly.", "Spread on tortilla.", "Add turkey, lettuce, and tomato.", "Roll up tightly.", "Cut in half to serve."]
    },
    "Protein Pancakes": {
        prepTime: "5 mins", cookTime: "10 mins", difficulty: "Easy", servings: "2",
        ingredients: ["protein powder", "eggs", "banana", "oats", "baking powder"],
        instructions: ["Blend all ingredients until smooth.", "Heat non-stick pan.", "Pour batter to make small pancakes.", "Cook 2-3 mins per side.", "Serve with berries."]
    },
    "Chicken and Broccoli": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken breast", "broccoli", "garlic", "olive oil", "soy sauce"],
        instructions: ["Cut chicken into strips.", "Steam broccoli until tender.", "Sauté chicken in olive oil.", "Add garlic and cooked broccoli.", "Season with soy sauce."]
    }
'@

$newContent = $content.Substring(0, $insertPoint) + $familiarHealthyEntrees + "`n" + $content.Substring($insertPoint)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ SUCCESS! Added 20 FAMILIAR HEALTHY HIGH-PROTEIN DISHES!"
Write-Host "🏠 These are everyday dishes everyone knows and cooks"
Write-Host "🍗 Simple ingredients you can find at any grocery store"
Write-Host "👨‍🍳 Easy cooking methods that don't require special skills"
Write-Host ""
Write-Host "Added dishes like:"
Write-Host "- Grilled Chicken Breast"
Write-Host "- Baked Salmon Fillet"
Write-Host "- Turkey Burger"
Write-Host "- Chicken Stir Fry"
Write-Host "- Tuna Steak"
Write-Host "- And 15 more familiar favorites!"
Write-Host ""
Write-Host "🎯 Perfect for people who want healthy protein without exotic ingredients!" 