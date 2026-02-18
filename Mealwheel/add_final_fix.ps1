# FINAL FIX - Add ALL remaining recipes carefully to the RIGHT place!
$content = Get-Content "script.js" -Raw
Write-Host "🔧 FINAL FIX - Adding all recipes to the RIGHT place! 🔧"

# Find the LAST recipe in recipeDatabase (before the closing brace, NOT in elements object)
$insertionPoint = $content.IndexOf('// DOM elements')

if ($insertionPoint -eq -1) {
    Write-Host "❌ Could not find insertion point!"
    exit 1
}

# Insert ALL our recipes right before the DOM elements section
$newRecipes = @'
,    "Spaghetti and Meatballs": {
        prepTime: "20 mins",
        cookTime: "30 mins",
        difficulty: "Medium",
        servings: "6",
        ingredients: ["1 lb spaghetti", "1 lb ground beef", "1 egg", "1/2 cup breadcrumbs", "Marinara sauce", "Parmesan cheese"],
        instructions: ["Mix beef, egg, breadcrumbs for meatballs.", "Brown meatballs in skillet.", "Simmer in marinara 20 minutes.", "Cook spaghetti al dente.", "Serve with sauce and cheese."]
    },
    "Chicken Parmesan": {
        prepTime: "15 mins",
        cookTime: "25 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: ["4 chicken breasts", "2 cups breadcrumbs", "1 cup flour", "2 eggs", "Marinara sauce", "Mozzarella", "Parmesan"],
        instructions: ["Pound chicken thin.", "Bread with flour, egg, breadcrumbs.", "Fry until golden.", "Top with sauce and cheese.", "Bake until cheese melts."]
    },
    "Beef Stir Fry": {
        prepTime: "15 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["1 lb beef strips", "Mixed vegetables", "Soy sauce", "Garlic", "Ginger", "Oil", "Rice"],
        instructions: ["Heat oil in wok.", "Stir-fry beef until browned.", "Add vegetables and seasonings.", "Cook until tender-crisp.", "Serve over rice."]
    },
    "Wings Appetizer": {
        prepTime: "10 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "8",
        ingredients: ["2 lbs chicken wings", "Buffalo sauce", "Blue cheese dressing", "Celery sticks"],
        instructions: ["Bake wings at 425°F for 45 minutes.", "Toss in buffalo sauce.", "Serve with blue cheese and celery."]
    },
    "Mozzarella Sticks": {
        prepTime: "15 mins",
        cookTime: "10 mins",
        difficulty: "Medium",
        servings: "6",
        ingredients: ["12 mozzarella sticks", "Flour", "Eggs", "Breadcrumbs", "Oil", "Marinara sauce"],
        instructions: ["Freeze mozzarella sticks 1 hour.", "Bread with flour, egg, breadcrumbs.", "Fry until golden.", "Serve with marinara."]
    },
    "Chocolate Chip Cookies": {
        prepTime: "15 mins",
        cookTime: "12 mins",
        difficulty: "Easy",
        servings: "24",
        ingredients: ["2 1/4 cups flour", "1 cup butter", "3/4 cup brown sugar", "1/2 cup sugar", "2 eggs", "2 cups chocolate chips"],
        instructions: ["Cream butter and sugars.", "Beat in eggs.", "Mix in flour gradually.", "Fold in chocolate chips.", "Bake at 375°F for 9-11 minutes."]
    },
    "Apple Pie": {
        prepTime: "45 mins",
        cookTime: "50 mins",
        difficulty: "Medium",
        servings: "8",
        ingredients: ["2 pie crusts", "8 apples", "1 cup sugar", "2 tbsp flour", "Cinnamon", "Butter"],
        instructions: ["Prepare crusts.", "Slice and season apples.", "Fill and cover.", "Bake 45-50 minutes."]
    },
    "Chocolate Cake": {
        prepTime: "20 mins",
        cookTime: "35 mins",
        difficulty: "Medium",
        servings: "12",
        ingredients: ["2 cups flour", "2 cups sugar", "3/4 cup cocoa", "2 eggs", "1 cup milk", "Oil"],
        instructions: ["Mix dry ingredients.", "Add wet ingredients.", "Bake in greased pans.", "Cool and frost."]
    },
    "Vanilla Ice Cream": {
        prepTime: "30 mins",
        cookTime: "0 mins",
        difficulty: "Medium",
        servings: "8",
        ingredients: ["2 cups heavy cream", "1 cup milk", "3/4 cup sugar", "1 tbsp vanilla", "6 egg yolks"],
        instructions: ["Make custard base.", "Cool completely.", "Churn in ice cream maker.", "Freeze until firm."]
    }
};

'@

$newContent = $content.Substring(0, $insertionPoint) + $newRecipes + "`n`n" + $content.Substring($insertionPoint)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ SUCCESS! Added recipes to the correct location!"
Write-Host "✅ Elements object should now be intact!"
Write-Host "✅ Get Started button should work again!"
Write-Host ""
Write-Host "🚀 Testing time!" 