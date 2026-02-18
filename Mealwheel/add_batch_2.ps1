# Add second batch of 10 popular missing recipes  
$content = Get-Content "script.js" -Raw

Write-Host "Adding Batch 2: 10 More Popular Recipes..."

# Find the exact insertion point before the closing brace of recipeDatabase
$insertionPoint = $content.LastIndexOf('};')

# New recipes batch 2 - More popular dishes
$newRecipes = @'
    "Fish and Chips": {
        prepTime: "20 mins",
        cookTime: "15 mins", 
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "2 lbs white fish fillets",
            "2 cups all-purpose flour",
            "1 cup beer",
            "2 tsp baking powder", 
            "2 lbs potatoes, cut into chips",
            "Vegetable oil for frying",
            "Salt and pepper to taste",
            "Malt vinegar for serving",
            "Mushy peas (optional)"
        ],
        instructions: [
            "Cut potatoes into thick chips and soak in cold water.",
            "Heat oil to 375°F in deep fryer or large pot.",
            "Make batter with flour, beer, and baking powder.",
            "Season fish with salt and pepper.",
            "Fry chips for 5 minutes, remove and drain.",
            "Dip fish in batter and fry for 4-5 minutes until golden.",
            "Fry chips again for 2-3 minutes until crispy.", 
            "Serve immediately with vinegar and mushy peas."
        ]
    },
    "Chicken Noodle Soup": {
        prepTime: "15 mins",
        cookTime: "30 mins",
        difficulty: "Easy", 
        servings: "6",
        ingredients: [
            "1 whole chicken breast, diced",
            "8 cups chicken broth",
            "3 carrots, sliced",
            "3 celery stalks, chopped",
            "1 onion, diced",
            "2 cloves garlic, minced",
            "8 oz egg noodles",
            "2 tbsp olive oil",
            "1 tsp dried thyme",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Heat olive oil in large pot over medium heat.",
            "Cook chicken pieces until no longer pink.",
            "Add onion, carrots, celery, and garlic, cook 5 minutes.",
            "Add chicken broth and thyme, bring to boil.",
            "Add noodles and cook according to package directions.",
            "Season with salt and pepper.",
            "Simmer until vegetables are tender.",
            "Serve hot with crackers."
        ]
    },
    "Beef Tacos": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb ground beef",
            "1 packet taco seasoning",
            "8 taco shells",
            "1 cup shredded lettuce",
            "2 tomatoes, diced",
            "1 cup shredded cheese",
            "1/2 cup sour cream", 
            "1/4 cup diced onions",
            "Salsa",
            "Hot sauce (optional)"
        ],
        instructions: [
            "Brown ground beef in large skillet over medium-high heat.",
            "Drain excess fat.",
            "Add taco seasoning and water according to package directions.",
            "Simmer for 5 minutes until thickened.",
            "Warm taco shells according to package directions.",
            "Fill shells with beef mixture.",
            "Top with lettuce, tomatoes, cheese, and sour cream.",
            "Serve with salsa and hot sauce."
        ]
    },
    "Caesar Salad": {
        prepTime: "15 mins",
        cookTime: "0 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 large romaine lettuce heads",
            "1/2 cup mayonnaise",
            "2 tbsp lemon juice",
            "2 cloves garlic, minced",
            "1 tsp Worcestershire sauce",
            "1/2 cup grated Parmesan cheese",
            "1 cup croutons",
            "2 tbsp olive oil",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Wash and chop romaine lettuce into bite-sized pieces.",
            "Make dressing by whisking mayo, lemon juice, garlic, and Worcestershire.",
            "Add olive oil gradually while whisking.",
            "Season dressing with salt and pepper.",
            "Toss lettuce with dressing in large bowl.",
            "Add half the Parmesan cheese and toss again.",
            "Top with remaining Parmesan and croutons.",
            "Serve immediately."
        ]
    },
    "Grilled Cheese & Tomato Soup": {
        prepTime: "10 mins", 
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "8 slices bread",
            "8 slices cheese (cheddar or American)",
            "4 tbsp butter",
            "1 can (28 oz) tomato soup",
            "1/2 cup milk or cream",
            "1 tsp dried basil",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Heat tomato soup in pot, add milk and basil.",
            "Butter one side of each bread slice.",
            "Place cheese between bread slices, buttered sides out.",
            "Heat skillet over medium heat.",
            "Cook sandwiches 3-4 minutes per side until golden brown.",
            "Cut sandwiches diagonally in half.",
            "Season soup with salt and pepper.",
            "Serve sandwiches with hot soup for dipping."
        ]
    },
    "Chicken Teriyaki": {
        prepTime: "10 mins",
        cookTime: "20 mins", 
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken breasts, sliced thin",
            "1/4 cup soy sauce",
            "2 tbsp honey",
            "2 tbsp rice vinegar",
            "1 tbsp cornstarch",
            "2 cloves garlic, minced",
            "1 tsp fresh ginger, grated",
            "2 tbsp vegetable oil",
            "2 green onions, sliced",
            "Sesame seeds for garnish"
        ],
        instructions: [
            "Mix soy sauce, honey, vinegar, cornstarch, garlic, and ginger.",
            "Heat oil in large skillet over medium-high heat.",
            "Cook chicken pieces for 5-6 minutes until cooked through.",
            "Pour teriyaki sauce over chicken.",
            "Cook 2-3 minutes until sauce thickens.",
            "Garnish with green onions and sesame seeds.",
            "Serve over rice or with vegetables."
        ]
    },
    "Beef Stroganoff": {
        prepTime: "15 mins",
        cookTime: "25 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "1 lb beef sirloin, sliced thin",
            "8 oz egg noodles",
            "1 onion, sliced",
            "8 oz mushrooms, sliced",
            "3 tbsp flour",
            "2 cups beef broth",
            "1 cup sour cream",
            "3 tbsp butter",
            "2 tbsp oil",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Cook egg noodles according to package directions.",
            "Heat oil in large skillet, cook beef until browned.",
            "Remove beef, add butter to pan.",
            "Cook onions and mushrooms until soft.",
            "Sprinkle with flour, cook 1 minute.",
            "Gradually add beef broth, stirring constantly.",
            "Return beef to pan, simmer 10 minutes.",
            "Stir in sour cream and serve over noodles."
        ]
    },
    "Chicken Alfredo": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "1 lb fettuccine pasta",
            "3 chicken breasts, sliced",
            "1/2 cup butter",
            "1 cup heavy cream",
            "1 cup grated Parmesan cheese",
            "3 cloves garlic, minced",
            "2 tbsp olive oil",
            "1/4 cup fresh parsley",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Cook fettuccine according to package directions.",
            "Season chicken with salt and pepper.",
            "Heat olive oil in large skillet, cook chicken until done.",
            "Remove chicken, keep warm.",
            "In same pan, melt butter and add garlic.",
            "Add cream and bring to gentle simmer.",
            "Whisk in Parmesan cheese until smooth.",
            "Toss pasta with sauce, add chicken and parsley."
        ]
    },
    "Pot Roast": {
        prepTime: "20 mins",
        cookTime: "3 hours",
        difficulty: "Medium", 
        servings: "6",
        ingredients: [
            "3 lb beef chuck roast",
            "6 potatoes, quartered",
            "4 carrots, cut in chunks",
            "1 onion, quartered",
            "3 cups beef broth",
            "2 tbsp vegetable oil",
            "2 tbsp flour",
            "2 tsp salt",
            "1 tsp black pepper",
            "1 tsp dried thyme"
        ],
        instructions: [
            "Preheat oven to 325°F (160°C).",
            "Season roast with salt, pepper, and thyme.",
            "Heat oil in Dutch oven, brown roast on all sides.",
            "Add vegetables around roast.",
            "Pour broth over everything.",
            "Cover and bake 2.5-3 hours until tender.",
            "Remove roast and vegetables.",
            "Make gravy with pan juices and flour if desired."
        ]
    },
    "Steak Dinner": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "4 ribeye or NY strip steaks",
            "4 tbsp olive oil",
            "4 cloves garlic, minced",
            "2 sprigs fresh rosemary",
            "4 tbsp butter",
            "Salt and pepper to taste",
            "Baked potatoes for serving",
            "Steamed broccoli for serving"
        ],
        instructions: [
            "Remove steaks from fridge 30 minutes before cooking.",
            "Season generously with salt and pepper.",
            "Heat oil in cast iron skillet over high heat.",
            "Cook steaks 3-4 minutes per side for medium-rare.",
            "Add butter, garlic, and rosemary to pan.",
            "Baste steaks with flavored butter.",
            "Let rest 5 minutes before serving.",
            "Serve with baked potatoes and vegetables."
        ]
    },
'@

# Insert the new recipes before the closing brace
$newContent = $content.Substring(0, $insertionPoint) + "," + $newRecipes + "`n" + $content.Substring($insertionPoint)

# Write back to file
$newContent | Set-Content "script.js"

Write-Host "Successfully added Batch 2 recipes:"
Write-Host "- Fish and Chips"
Write-Host "- Chicken Noodle Soup" 
Write-Host "- Beef Tacos"
Write-Host "- Caesar Salad"
Write-Host "- Grilled Cheese & Tomato Soup"
Write-Host "- Chicken Teriyaki"
Write-Host "- Beef Stroganoff"
Write-Host "- Chicken Alfredo"
Write-Host "- Pot Roast"
Write-Host "- Steak Dinner"
Write-Host ""
Write-Host "Total recipes now: ~55"
Write-Host "Remaining to add: ~180" 