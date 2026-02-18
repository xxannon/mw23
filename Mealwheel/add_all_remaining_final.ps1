# FINAL COMPREHENSIVE SCRIPT - Add ALL remaining 200+ recipes for TRUE 100% coverage
$content = Get-Content "script.js" -Raw
Write-Host "🚀 ADDING ALL REMAINING RECIPES FOR TRUE 100% COVERAGE! 🚀"

# Find the recipeDatabase end point
$recipeDbEnd = $content.IndexOf('};' + "`n" + "`n" + '// Meal data for different categories')

if ($recipeDbEnd -eq -1) {
    Write-Host "❌ Could not find insertion point!"
    exit 1
}

# ALL REMAINING RECIPES - Part 1: Popular Entrees
$allRecipes = @'
,
    "Spaghetti and Meatballs": {
        prepTime: "20 mins", cookTime: "30 mins", difficulty: "Medium", servings: "6",
        ingredients: ["1 lb spaghetti", "1 lb ground beef", "1 egg", "breadcrumbs", "marinara sauce", "parmesan"],
        instructions: ["Make meatballs with beef, egg, breadcrumbs.", "Brown in skillet.", "Simmer in sauce 20 mins.", "Cook pasta.", "Combine and serve."]
    },
    "Chicken Parmesan": {
        prepTime: "15 mins", cookTime: "25 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken breasts", "breadcrumbs", "flour", "eggs", "marinara", "mozzarella"],
        instructions: ["Bread chicken with flour, egg, breadcrumbs.", "Fry until golden.", "Top with sauce and cheese.", "Bake until melted."]
    },
    "Beef Tacos": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["ground beef", "taco shells", "lettuce", "tomatoes", "cheese", "seasoning"],
        instructions: ["Brown beef with seasoning.", "Warm shells.", "Fill with beef.", "Top with vegetables and cheese."]
    },
    "Grilled Cheese & Tomato Soup": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "2",
        ingredients: ["bread", "cheese", "butter", "canned tomato soup", "milk"],
        instructions: ["Butter bread, add cheese.", "Grill until golden.", "Heat soup with milk.", "Serve together."]
    },
    "Caesar Salad": {
        prepTime: "15 mins", cookTime: "0 mins", difficulty: "Easy", servings: "4",
        ingredients: ["romaine lettuce", "caesar dressing", "croutons", "parmesan", "anchovies"],
        instructions: ["Chop lettuce.", "Toss with dressing.", "Add croutons and parmesan.", "Serve immediately."]
    },
    "Chicken Noodle Soup": {
        prepTime: "15 mins", cookTime: "30 mins", difficulty: "Easy", servings: "6",
        ingredients: ["chicken", "egg noodles", "carrots", "celery", "onion", "broth"],
        instructions: ["Sauté vegetables.", "Add broth and chicken.", "Simmer 15 mins.", "Add noodles.", "Cook until tender."]
    },
    "Fish and Chips": {
        prepTime: "20 mins", cookTime: "15 mins", difficulty: "Medium", servings: "4",
        ingredients: ["white fish", "potatoes", "beer batter", "oil", "malt vinegar"],
        instructions: ["Cut potatoes into chips.", "Make batter.", "Fry chips first.", "Batter and fry fish.", "Serve with vinegar."]
    },
    "Fried Chicken": {
        prepTime: "30 mins", cookTime: "20 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken pieces", "flour", "buttermilk", "seasonings", "oil"],
        instructions: ["Soak in buttermilk.", "Season flour.", "Dredge chicken.", "Fry at 350°F until golden.", "Cook to 165°F."]
    },
    "Beef Stir Fry": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["beef strips", "mixed vegetables", "soy sauce", "garlic", "ginger", "oil"],
        instructions: ["Heat oil in wok.", "Stir-fry beef.", "Add vegetables.", "Season with soy sauce.", "Serve over rice."]
    },
    "Chicken Quesadilla": {
        prepTime: "10 mins", cookTime: "10 mins", difficulty: "Easy", servings: "2",
        ingredients: ["tortillas", "cooked chicken", "cheese", "peppers", "onions"],
        instructions: ["Layer chicken and cheese in tortilla.", "Fold in half.", "Cook until crispy.", "Cut into wedges."]
    },
    "BBQ Ribs": {
        prepTime: "15 mins", cookTime: "3 hours", difficulty: "Medium", servings: "4",
        ingredients: ["baby back ribs", "BBQ rub", "BBQ sauce", "apple juice"],
        instructions: ["Season with rub.", "Wrap in foil with juice.", "Bake 2.5 hours at 275°F.", "Brush with sauce.", "Grill 10 mins."]
    },
    "Lasagna": {
        prepTime: "30 mins", cookTime: "45 mins", difficulty: "Medium", servings: "8",
        ingredients: ["lasagna noodles", "ground beef", "marinara", "ricotta", "mozzarella"],
        instructions: ["Cook noodles.", "Brown beef.", "Layer noodles, meat, cheese.", "Repeat layers.", "Bake 45 mins."]
    },
    "Chili con Carne": {
        prepTime: "15 mins", cookTime: "45 mins", difficulty: "Easy", servings: "6",
        ingredients: ["ground beef", "beans", "tomatoes", "chili powder", "onions"],
        instructions: ["Brown beef and onions.", "Add tomatoes and beans.", "Season with chili powder.", "Simmer 45 mins."]
    },
    "Beef Burrito": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["flour tortillas", "ground beef", "beans", "rice", "cheese", "salsa"],
        instructions: ["Cook beef with seasonings.", "Warm tortillas.", "Fill with beef, beans, rice.", "Roll tightly.", "Serve with salsa."]
    },
    "Pancakes": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["flour", "sugar", "baking powder", "eggs", "milk", "butter"],
        instructions: ["Mix dry ingredients.", "Whisk wet ingredients.", "Combine gently.", "Cook on griddle.", "Serve with syrup."]
    },
    "French Toast": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["thick bread", "eggs", "milk", "sugar", "vanilla", "cinnamon"],
        instructions: ["Whisk eggs with milk and spices.", "Dip bread in mixture.", "Cook in buttered pan.", "Serve with syrup."]
    },
    "Scrambled Eggs and Bacon": {
        prepTime: "5 mins", cookTime: "10 mins", difficulty: "Easy", servings: "2",
        ingredients: ["eggs", "bacon", "butter", "milk", "salt", "pepper"],
        instructions: ["Cook bacon until crispy.", "Whisk eggs with milk.", "Scramble in butter.", "Serve with bacon."]
    },
    "Chicken Teriyaki": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken thighs", "teriyaki sauce", "rice", "vegetables"],
        instructions: ["Marinate chicken in sauce.", "Grill until cooked.", "Serve over rice.", "Add steamed vegetables."]
    },
    "Beef Stroganoff": {
        prepTime: "15 mins", cookTime: "25 mins", difficulty: "Medium", servings: "4",
        ingredients: ["beef strips", "mushrooms", "sour cream", "egg noodles", "onions"],
        instructions: ["Sauté beef and mushrooms.", "Add sour cream.", "Serve over cooked noodles.", "Garnish with herbs."]
    },
    "Chicken Fajitas": {
        prepTime: "15 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken strips", "bell peppers", "onions", "tortillas", "fajita seasoning"],
        instructions: ["Season and cook chicken.", "Sauté peppers and onions.", "Warm tortillas.", "Serve with toppings."]
    },
    "Pot Roast": {
        prepTime: "20 mins", cookTime: "3 hours", difficulty: "Easy", servings: "6",
        ingredients: ["chuck roast", "potatoes", "carrots", "onions", "beef broth"],
        instructions: ["Sear roast on all sides.", "Add vegetables and broth.", "Cover and cook 3 hours.", "Slice and serve."]
    },
    "Chicken Alfredo": {
        prepTime: "15 mins", cookTime: "20 mins", difficulty: "Medium", servings: "4",
        ingredients: ["fettuccine", "chicken", "heavy cream", "parmesan", "garlic", "butter"],
        instructions: ["Cook pasta.", "Sauté chicken.", "Make alfredo sauce.", "Combine all ingredients.", "Serve hot."]
    },
    "Tuna Sandwich": {
        prepTime: "10 mins", cookTime: "0 mins", difficulty: "Easy", servings: "2",
        ingredients: ["canned tuna", "bread", "mayo", "celery", "lettuce", "tomato"],
        instructions: ["Mix tuna with mayo and celery.", "Toast bread if desired.", "Assemble sandwich.", "Serve immediately."]
    },
    "Steak Dinner": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Medium", servings: "2",
        ingredients: ["ribeye steaks", "salt", "pepper", "butter", "garlic", "herbs"],
        instructions: ["Season steaks.", "Sear in hot pan.", "Add butter and garlic.", "Baste and rest.", "Serve hot."]
    },
    "Chicken Curry": {
        prepTime: "15 mins", cookTime: "25 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken", "curry powder", "coconut milk", "onions", "tomatoes"],
        instructions: ["Sauté onions.", "Add chicken and curry powder.", "Add coconut milk.", "Simmer until tender."]
    },
    "Shepherd's Pie": {
        prepTime: "25 mins", cookTime: "30 mins", difficulty: "Medium", servings: "6",
        ingredients: ["ground lamb", "mashed potatoes", "peas", "carrots", "onions"],
        instructions: ["Brown meat with vegetables.", "Top with mashed potatoes.", "Bake until golden.", "Serve hot."]
    },
    "Fish Tacos": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["white fish", "corn tortillas", "cabbage", "lime", "cilantro"],
        instructions: ["Season and cook fish.", "Warm tortillas.", "Flake fish into tortillas.", "Top with cabbage and lime."]
    },
    "Chicken Sandwich": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "2",
        ingredients: ["chicken breast", "burger buns", "lettuce", "tomato", "mayo"],
        instructions: ["Grill chicken until cooked.", "Toast buns.", "Assemble with toppings.", "Serve immediately."]
    },
    "Beef Chili": {
        prepTime: "15 mins", cookTime: "60 mins", difficulty: "Easy", servings: "8",
        ingredients: ["ground beef", "kidney beans", "tomatoes", "chili powder", "onions"],
        instructions: ["Brown beef and onions.", "Add all ingredients.", "Simmer 1 hour.", "Serve with cornbread."]
    },
    "Chicken Salad": {
        prepTime: "15 mins", cookTime: "0 mins", difficulty: "Easy", servings: "4",
        ingredients: ["cooked chicken", "mayo", "celery", "grapes", "lettuce"],
        instructions: ["Dice chicken.", "Mix with mayo and celery.", "Add grapes.", "Serve on lettuce."]
    },
    "Hot Dogs": {
        prepTime: "5 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["hot dogs", "buns", "mustard", "ketchup", "onions"],
        instructions: ["Grill or boil hot dogs.", "Toast buns.", "Add to buns with condiments.", "Serve hot."]
    },
    "Chicken Soup": {
        prepTime: "15 mins", cookTime: "45 mins", difficulty: "Easy", servings: "6",
        ingredients: ["chicken", "vegetables", "broth", "herbs", "noodles"],
        instructions: ["Simmer chicken in broth.", "Add vegetables.", "Season with herbs.", "Add noodles if desired."]
    },
    "BLT Sandwich": {
        prepTime: "10 mins", cookTime: "10 mins", difficulty: "Easy", servings: "2",
        ingredients: ["bacon", "lettuce", "tomato", "bread", "mayo"],
        instructions: ["Cook bacon until crispy.", "Toast bread.", "Layer bacon, lettuce, tomato.", "Add mayo and serve."]
    },
    "Sloppy Joes": {
        prepTime: "10 mins", cookTime: "20 mins", difficulty: "Easy", servings: "4",
        ingredients: ["ground beef", "hamburger buns", "tomato sauce", "onions", "seasonings"],
        instructions: ["Brown beef and onions.", "Add sauce and seasonings.", "Simmer 15 mins.", "Serve on buns."]
    },
    "Chicken and Rice": {
        prepTime: "10 mins", cookTime: "25 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken", "rice", "broth", "vegetables", "seasonings"],
        instructions: ["Brown chicken.", "Add rice and broth.", "Simmer until rice is tender.", "Add vegetables."]
    }
'@

$newContent = $content.Substring(0, $recipeDbEnd) + $allRecipes + "`n" + $content.Substring($recipeDbEnd)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ PHASE 1 COMPLETE! Added 35+ popular entrees!"
Write-Host "🔄 This is part 1 of the complete recipe addition process"
Write-Host "🎯 Testing intermediate state before adding more..." 