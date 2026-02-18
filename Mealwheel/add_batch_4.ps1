# Add fourth batch - International Favorites & More Popular Dishes
$content = Get-Content "script.js" -Raw

Write-Host "Adding Batch 4: International Favorites..."

$insertionPoint = $content.LastIndexOf('};')

$newRecipes = @'
    "Sloppy Joes": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb ground beef",
            "1/2 cup ketchup",
            "2 tbsp brown sugar",
            "1 tbsp mustard",
            "1 tbsp Worcestershire sauce",
            "1 onion, diced",
            "4 hamburger buns"
        ],
        instructions: [
            "Brown ground beef with onions.",
            "Drain excess fat.",
            "Add ketchup, brown sugar, mustard, and Worcestershire.",
            "Simmer 10 minutes until thickened.",
            "Toast buns if desired.",
            "Serve meat mixture on buns."
        ]
    },
    "Chicken and Rice": {
        prepTime: "10 mins",
        cookTime: "30 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken breasts",
            "2 cups rice",
            "4 cups chicken broth",
            "1 onion, diced",
            "2 cloves garlic",
            "2 tbsp oil",
            "Salt, pepper, herbs"
        ],
        instructions: [
            "Season chicken and brown in oil.",
            "Remove chicken, cook onion and garlic.",
            "Add rice, stir for 2 minutes.",
            "Add broth and return chicken.",
            "Bring to boil, reduce heat.",
            "Cover and simmer 20 minutes."
        ]
    },
    "Grilled Chicken Breast": {
        prepTime: "5 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken breasts",
            "3 tbsp olive oil",
            "2 tsp garlic powder",
            "1 tsp paprika",
            "Salt and pepper",
            "Lemon wedges"
        ],
        instructions: [
            "Pound chicken to even thickness.",
            "Mix oil with spices.",
            "Marinate chicken 15 minutes.",
            "Preheat grill to medium-high.",
            "Grill 6-7 minutes per side.",
            "Check internal temp reaches 165°F.",
            "Rest 5 minutes before serving."
        ]
    },
    "Beef and Broccoli": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb beef sirloin, sliced",
            "4 cups broccoli florets",
            "3 tbsp soy sauce",
            "2 tbsp oyster sauce",
            "1 tbsp cornstarch",
            "2 tbsp oil",
            "2 cloves garlic",
            "Rice for serving"
        ],
        instructions: [
            "Mix soy sauce, oyster sauce, and cornstarch.",
            "Heat oil in wok over high heat.",
            "Stir-fry beef until browned.",
            "Add garlic and broccoli.",
            "Stir-fry 3 minutes.",
            "Add sauce and toss.",
            "Serve over rice."
        ]
    },
    "Baked Salmon": {
        prepTime: "5 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 salmon fillets",
            "2 tbsp olive oil",
            "2 tbsp lemon juice",
            "2 cloves garlic, minced",
            "1 tsp dried dill",
            "Salt and pepper"
        ],
        instructions: [
            "Preheat oven to 400°F.",
            "Place salmon on baking sheet.",
            "Mix oil, lemon, garlic, and dill.",
            "Brush mixture over salmon.",
            "Season with salt and pepper.",
            "Bake 12-15 minutes until flaky."
        ]
    },
    "Turkey Meatballs": {
        prepTime: "20 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 lbs ground turkey",
            "1/2 cup breadcrumbs",
            "1 egg",
            "1/4 cup parmesan",
            "2 cloves garlic",
            "2 tbsp oil",
            "Marinara sauce"
        ],
        instructions: [
            "Mix turkey, breadcrumbs, egg, cheese, and garlic.",
            "Form into 20 meatballs.",
            "Heat oil in large skillet.",
            "Brown meatballs on all sides.",
            "Add marinara sauce.",
            "Simmer 15 minutes covered.",
            "Serve over pasta."
        ]
    },
    "Chicken Fried Rice": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "3 cups cooked rice",
            "2 cups cooked chicken, diced",
            "3 eggs, beaten",
            "2 tbsp soy sauce",
            "2 tbsp oil",
            "2 green onions",
            "1 cup frozen peas"
        ],
        instructions: [
            "Heat oil in large skillet or wok.",
            "Scramble eggs, remove from pan.",
            "Add rice and break up clumps.",
            "Add chicken and peas.",
            "Stir in soy sauce.",
            "Add eggs back and green onions.",
            "Stir-fry until heated through."
        ]
    },
    "Pork Tenderloin": {
        prepTime: "10 mins",
        cookTime: "25 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "2 pork tenderloins",
            "2 tbsp brown sugar",
            "1 tbsp paprika",
            "1 tsp garlic powder",
            "1 tsp salt",
            "1/2 tsp pepper",
            "2 tbsp oil"
        ],
        instructions: [
            "Preheat oven to 425°F.",
            "Mix spices and rub on pork.",
            "Heat oil in oven-safe skillet.",
            "Sear pork on all sides.",
            "Transfer to oven for 15-20 minutes.",
            "Cook to 145°F internal temp.",
            "Rest 5 minutes before slicing."
        ]
    },
    "Shrimp Scampi": {
        prepTime: "10 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb large shrimp, peeled",
            "1 lb linguine",
            "6 cloves garlic, minced",
            "1/2 cup white wine",
            "4 tbsp butter",
            "3 tbsp olive oil",
            "Lemon juice and parsley"
        ],
        instructions: [
            "Cook linguine according to package.",
            "Heat oil and butter in large skillet.",
            "Add garlic, cook 1 minute.",
            "Add shrimp, cook until pink.",
            "Add wine and lemon juice.",
            "Toss with pasta and parsley.",
            "Serve immediately."
        ]
    },
    "Chicken and Rice Casserole": {
        prepTime: "15 mins",
        cookTime: "45 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: [
            "3 cups cooked chicken",
            "2 cups rice",
            "1 can cream of mushroom soup",
            "2 cups chicken broth",
            "1 cup frozen vegetables",
            "1 cup shredded cheese"
        ],
        instructions: [
            "Preheat oven to 350°F.",
            "Mix all ingredients except cheese.",
            "Pour into greased 9x13 dish.",
            "Cover with foil.",
            "Bake 35 minutes.",
            "Top with cheese, bake 10 more minutes.",
            "Let rest 5 minutes before serving."
        ]
    },
    "Baked Ziti": {
        prepTime: "20 mins",
        cookTime: "30 mins",
        difficulty: "Easy",
        servings: "8",
        ingredients: [
            "1 lb ziti pasta",
            "1 lb ground beef",
            "4 cups marinara sauce",
            "15 oz ricotta cheese",
            "3 cups mozzarella",
            "1/2 cup parmesan",
            "Italian seasoning"
        ],
        instructions: [
            "Cook pasta according to package.",
            "Brown beef and add marinara.",
            "Mix pasta with meat sauce.",
            "Layer half pasta, all ricotta, half mozzarella.",
            "Top with remaining pasta and mozzarella.",
            "Sprinkle with parmesan.",
            "Bake at 375°F for 25 minutes."
        ]
    },
    "Tuna Melts": {
        prepTime: "10 mins",
        cookTime: "5 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 cans tuna",
            "4 English muffin halves",
            "1/4 cup mayo",
            "1 celery stalk, diced",
            "4 slices cheese",
            "Tomato slices"
        ],
        instructions: [
            "Mix tuna, mayo, and celery.",
            "Toast muffin halves.",
            "Spread tuna mixture on muffins.",
            "Top with tomato and cheese.",
            "Broil 2-3 minutes until cheese melts.",
            "Serve hot."
        ]
    },
    "Chicken Enchiladas": {
        prepTime: "20 mins",
        cookTime: "25 mins",
        difficulty: "Medium",
        servings: "6",
        ingredients: [
            "8 flour tortillas",
            "3 cups cooked chicken, shredded",
            "2 cups enchilada sauce",
            "2 cups shredded cheese",
            "1/2 cup diced onions",
            "Sour cream and cilantro"
        ],
        instructions: [
            "Preheat oven to 375°F.",
            "Mix chicken with 1/2 cup cheese and onions.",
            "Fill tortillas and roll up.",
            "Place in greased baking dish.",
            "Pour sauce over enchiladas.",
            "Top with remaining cheese.",
            "Bake 20 minutes until hot and bubbly."
        ]
    },
    "Beef Stew": {
        prepTime: "20 mins",
        cookTime: "2 hours",
        difficulty: "Medium",
        servings: "6",
        ingredients: [
            "3 lbs beef chuck, cubed",
            "6 potatoes, cubed",
            "4 carrots, sliced",
            "2 onions, diced",
            "4 cups beef broth",
            "2 tbsp tomato paste",
            "2 tbsp flour",
            "Herbs and seasonings"
        ],
        instructions: [
            "Brown beef in large pot.",
            "Add onions and cook until soft.",
            "Sprinkle with flour, stir.",
            "Add broth, tomato paste, herbs.",
            "Bring to boil, reduce heat.",
            "Simmer 1.5 hours until tender.",
            "Add vegetables, cook 30 more minutes."
        ]
    },
    "Chicken Teriyaki Bowl": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken thighs",
            "2 cups cooked rice",
            "1/4 cup teriyaki sauce",
            "1 tbsp oil",
            "2 cups steamed vegetables",
            "Sesame seeds",
            "Green onions"
        ],
        instructions: [
            "Cook rice according to package.",
            "Season chicken and cook in oil.",
            "Brush with teriyaki sauce.",
            "Steam vegetables until tender.",
            "Serve chicken over rice.",
            "Add vegetables on the side.",
            "Garnish with seeds and onions."
        ]
    }
'@

$newContent = $content.Substring(0, $insertionPoint) + "," + $newRecipes + "`n" + $content.Substring($insertionPoint)
$newContent | Set-Content "script.js"

Write-Host "Successfully added Batch 4: International Favorites (15 recipes)"
Write-Host "Total recipes now: ~85"
Write-Host "Remaining: ~150" 