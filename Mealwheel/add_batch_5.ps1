# Add fifth batch - Seafood & Healthy Options
$content = Get-Content "script.js" -Raw
Write-Host "Adding Batch 5: Seafood & Healthy Options..."
$insertionPoint = $content.LastIndexOf('};')

$newRecipes = @'
    "Pork Chops": {
        prepTime: "5 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 pork chops",
            "2 tbsp olive oil",
            "1 tsp garlic powder",
            "1 tsp paprika",
            "Salt and pepper"
        ],
        instructions: [
            "Season pork chops with spices.",
            "Heat oil in large skillet.",
            "Cook chops 4-5 minutes per side.",
            "Check internal temp reaches 145°F.",
            "Rest 3 minutes before serving."
        ]
    },
    "Chicken Fajita Bowl": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken breasts, sliced",
            "2 bell peppers",
            "1 onion",
            "2 cups rice",
            "2 tbsp fajita seasoning",
            "Black beans, corn, cheese"
        ],
        instructions: [
            "Cook rice according to package.",
            "Season chicken with fajita seasoning.",
            "Cook chicken, peppers, and onions.",
            "Serve over rice with toppings."
        ]
    },
    "Baked Cod": {
        prepTime: "5 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 cod fillets",
            "2 tbsp butter, melted",
            "1 tbsp lemon juice",
            "1 tsp herbs",
            "Salt and pepper"
        ],
        instructions: [
            "Preheat oven to 400°F.",
            "Place cod on baking sheet.",
            "Brush with butter and lemon.",
            "Season with herbs, salt, pepper.",
            "Bake 12-15 minutes until flaky."
        ]
    },
    "Turkey Burger": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb ground turkey",
            "4 burger buns",
            "1 egg",
            "1/4 cup breadcrumbs",
            "Seasonings and toppings"
        ],
        instructions: [
            "Mix turkey, egg, breadcrumbs, seasonings.",
            "Form into 4 patties.",
            "Cook in skillet 6-7 minutes per side.",
            "Check internal temp 165°F.",
            "Serve on buns with toppings."
        ]
    },
    "Chicken Marsala": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "4 chicken breasts",
            "8 oz mushrooms",
            "1/2 cup Marsala wine",
            "1/2 cup cream",
            "2 tbsp flour",
            "Butter and oil"
        ],
        instructions: [
            "Pound chicken thin, dredge in flour.",
            "Cook chicken in oil until golden.",
            "Cook mushrooms in same pan.",
            "Add wine and cream, simmer.",
            "Return chicken to sauce."
        ]
    },
    "Beef and Mushroom Skillet": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb ground beef",
            "8 oz mushrooms",
            "1 onion",
            "2 tbsp Worcestershire",
            "1 cup beef broth",
            "Rice or noodles"
        ],
        instructions: [
            "Brown beef in large skillet.",
            "Add mushrooms and onions.",
            "Add Worcestershire and broth.",
            "Simmer 10 minutes.",
            "Serve over rice or noodles."
        ]
    },
    "Chicken Piccata": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "4 chicken breasts",
            "1/2 cup flour",
            "1/4 cup lemon juice",
            "1/4 cup white wine",
            "2 tbsp capers",
            "Butter and oil"
        ],
        instructions: [
            "Pound chicken thin, dredge in flour.",
            "Cook in oil until golden.",
            "Make sauce with lemon, wine, capers.",
            "Add butter to sauce.",
            "Pour over chicken."
        ]
    },
    "Honey Garlic Chicken": {
        prepTime: "5 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken thighs",
            "1/4 cup honey",
            "3 cloves garlic",
            "2 tbsp soy sauce",
            "1 tbsp oil"
        ],
        instructions: [
            "Mix honey, garlic, soy sauce.",
            "Season chicken and cook in oil.",
            "Brush with honey mixture.",
            "Cook until 165°F internal temp."
        ]
    },
    "Beef Fajitas": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 lbs beef strips",
            "2 bell peppers",
            "1 onion",
            "Fajita seasoning",
            "Tortillas and toppings"
        ],
        instructions: [
            "Season beef with fajita seasoning.",
            "Cook beef in hot skillet.",
            "Cook peppers and onions.",
            "Serve with warm tortillas."
        ]
    },
    "Lemon Herb Salmon": {
        prepTime: "5 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 salmon fillets",
            "2 lemons",
            "Fresh herbs",
            "Olive oil",
            "Salt and pepper"
        ],
        instructions: [
            "Preheat oven to 425°F.",
            "Place salmon on baking sheet.",
            "Drizzle with oil and lemon.",
            "Season with herbs and spices.",
            "Bake 12-15 minutes."
        ]
    },
    "Chicken Tikka Masala": {
        prepTime: "20 mins",
        cookTime: "30 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "2 lbs chicken, cubed",
            "1 can tomato sauce",
            "1/2 cup cream",
            "Curry spices",
            "Yogurt for marinade",
            "Rice for serving"
        ],
        instructions: [
            "Marinate chicken in spiced yogurt.",
            "Cook chicken until done.",
            "Make sauce with tomatoes and spices.",
            "Add cream and chicken.",
            "Serve over rice."
        ]
    },
    "Beef Lo Mein": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb beef strips",
            "8 oz lo mein noodles",
            "Mixed vegetables",
            "Soy sauce",
            "Oyster sauce",
            "Oil for cooking"
        ],
        instructions: [
            "Cook noodles according to package.",
            "Stir-fry beef in hot oil.",
            "Add vegetables and sauces.",
            "Toss with noodles.",
            "Serve immediately."
        ]
    },
    "Grilled Shrimp Skewers": {
        prepTime: "15 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 lbs large shrimp",
            "Olive oil",
            "Garlic",
            "Lemon juice",
            "Seasonings",
            "Wooden skewers"
        ],
        instructions: [
            "Marinate shrimp in oil, garlic, lemon.",
            "Thread onto skewers.",
            "Grill 2-3 minutes per side.",
            "Serve immediately."
        ]
    },
    "Chicken Cacciatore": {
        prepTime: "15 mins",
        cookTime: "45 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "4 chicken pieces",
            "1 can tomatoes",
            "Bell peppers",
            "Onions",
            "Mushrooms",
            "Italian herbs"
        ],
        instructions: [
            "Brown chicken pieces.",
            "Cook vegetables until soft.",
            "Add tomatoes and herbs.",
            "Simmer 30 minutes until tender."
        ]
    },
    "Beef Kabobs": {
        prepTime: "20 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 lbs beef cubes",
            "Vegetables for skewers",
            "Marinade ingredients",
            "Wooden skewers"
        ],
        instructions: [
            "Marinate beef 30 minutes.",
            "Thread beef and vegetables on skewers.",
            "Grill 10-15 minutes, turning frequently.",
            "Serve hot."
        ]
    }
'@

$newContent = $content.Substring(0, $insertionPoint) + "," + $newRecipes + "`n" + $content.Substring($insertionPoint)
$newContent | Set-Content "script.js"
Write-Host "Successfully added Batch 5: Seafood & Healthy Options (15 recipes)"
Write-Host "Total recipes now: ~100"
Write-Host "Remaining: ~135" 