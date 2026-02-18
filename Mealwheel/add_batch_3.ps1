# Add third batch - Breakfast & Comfort Foods
$content = Get-Content "script.js" -Raw

Write-Host "Adding Batch 3: Breakfast & Comfort Foods..."

$insertionPoint = $content.LastIndexOf('};')

$newRecipes = @'
    "Scrambled Eggs and Bacon": {
        prepTime: "5 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "8 large eggs",
            "8 strips bacon",
            "2 tbsp butter",
            "1/4 cup milk",
            "Salt and pepper to taste",
            "Chives for garnish"
        ],
        instructions: [
            "Cook bacon in large skillet until crispy, set aside.",
            "Beat eggs with milk, salt, and pepper.",
            "Melt butter in non-stick pan over medium-low heat.",
            "Pour in eggs and gently stir with spatula.",
            "Cook slowly, stirring frequently until creamy.",
            "Remove from heat while slightly wet.",
            "Serve with crispy bacon and chives."
        ]
    },
    "Chicken Quesadilla": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 large flour tortillas",
            "2 cups cooked chicken, diced",
            "2 cups shredded cheese",
            "1 bell pepper, diced",
            "1/2 onion, diced",
            "2 tbsp oil",
            "Sour cream and salsa for serving"
        ],
        instructions: [
            "Mix chicken, cheese, peppers, and onions.",
            "Place filling on half of each tortilla.",
            "Fold tortillas in half.",
            "Heat oil in large skillet over medium heat.",
            "Cook quesadillas 2-3 minutes per side until golden.",
            "Cut into wedges.",
            "Serve with sour cream and salsa."
        ]
    },
    "Chili con Carne": {
        prepTime: "15 mins",
        cookTime: "45 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: [
            "2 lbs ground beef",
            "2 cans kidney beans",
            "1 can diced tomatoes",
            "1 onion, diced",
            "3 cloves garlic, minced",
            "2 tbsp chili powder",
            "1 tsp cumin",
            "Salt and pepper to taste",
            "Cheese and sour cream for serving"
        ],
        instructions: [
            "Brown ground beef in large pot.",
            "Add onion and garlic, cook until soft.",
            "Add spices and cook 1 minute.",
            "Add tomatoes and beans with liquid.",
            "Bring to boil, then simmer 30 minutes.",
            "Season with salt and pepper.",
            "Serve hot with cheese and sour cream."
        ]
    },
    "Beef Burrito": {
        prepTime: "15 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb ground beef",
            "4 large flour tortillas",
            "2 cups cooked rice",
            "1 can black beans",
            "1 cup shredded cheese",
            "1 packet taco seasoning",
            "Lettuce, tomatoes, sour cream"
        ],
        instructions: [
            "Brown beef and add taco seasoning.",
            "Warm tortillas in microwave.",
            "Layer rice, beans, beef, and cheese on tortillas.",
            "Add lettuce, tomatoes, and sour cream.",
            "Roll tightly, tucking in sides.",
            "Serve immediately or wrap in foil."
        ]
    },
    "Chicken Fajitas": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken breasts, sliced",
            "2 bell peppers, sliced",
            "1 large onion, sliced",
            "3 tbsp oil",
            "2 tsp chili powder",
            "1 tsp cumin",
            "8 flour tortillas",
            "Cheese, sour cream, guacamole"
        ],
        instructions: [
            "Season chicken with spices.",
            "Heat oil in large skillet over high heat.",
            "Cook chicken until done, remove.",
            "Cook peppers and onions until tender.",
            "Return chicken to pan, toss together.",
            "Warm tortillas and serve with toppings."
        ]
    },
    "Tuna Sandwich": {
        prepTime: "10 mins",
        cookTime: "0 mins",
        difficulty: "Easy",
        servings: "2",
        ingredients: [
            "2 cans tuna in water",
            "4 slices bread",
            "3 tbsp mayonnaise",
            "1 celery stalk, diced",
            "1/4 red onion, diced",
            "Lettuce leaves",
            "Tomato slices",
            "Salt and pepper"
        ],
        instructions: [
            "Drain tuna and flake in bowl.",
            "Mix with mayo, celery, and onion.",
            "Season with salt and pepper.",
            "Toast bread if desired.",
            "Spread tuna mixture on bread.",
            "Add lettuce and tomato.",
            "Close sandwich and serve."
        ]
    },
    "Chicken Curry": {
        prepTime: "15 mins",
        cookTime: "30 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "2 lbs chicken thighs, cubed",
            "1 can coconut milk",
            "2 tbsp curry powder",
            "1 onion, diced",
            "3 cloves garlic, minced",
            "1 tbsp ginger, grated",
            "2 tbsp oil",
            "Rice for serving"
        ],
        instructions: [
            "Heat oil in large pot over medium heat.",
            "Cook chicken until browned.",
            "Add onion, garlic, and ginger.",
            "Add curry powder, cook 1 minute.",
            "Pour in coconut milk and simmer 20 minutes.",
            "Season with salt and pepper.",
            "Serve over rice."
        ]
    },
    "Shepherd's Pie": {
        prepTime: "20 mins",
        cookTime: "30 mins",
        difficulty: "Medium",
        servings: "6",
        ingredients: [
            "2 lbs ground lamb or beef",
            "4 cups mashed potatoes",
            "2 cups mixed vegetables",
            "1 onion, diced",
            "2 tbsp tomato paste",
            "1 cup beef broth",
            "2 tbsp oil"
        ],
        instructions: [
            "Preheat oven to 400°F.",
            "Brown meat with onions.",
            "Add tomato paste and broth.",
            "Simmer until thickened.",
            "Add vegetables to meat mixture.",
            "Top with mashed potatoes.",
            "Bake 25 minutes until golden."
        ]
    },
    "Fish Tacos": {
        prepTime: "15 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 lbs white fish fillets",
            "8 corn tortillas",
            "2 cups cabbage, shredded",
            "1/2 cup sour cream",
            "2 tbsp lime juice",
            "1 tsp cumin",
            "Oil for cooking",
            "Hot sauce"
        ],
        instructions: [
            "Season fish with cumin and salt.",
            "Cook fish in oil until flaky.",
            "Warm tortillas.",
            "Mix cabbage with sour cream and lime.",
            "Flake fish and fill tortillas.",
            "Top with cabbage slaw.",
            "Serve with hot sauce."
        ]
    },
    "Chicken Sandwich": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken breasts",
            "4 hamburger buns",
            "4 slices cheese",
            "Lettuce leaves",
            "Tomato slices",
            "Mayo and mustard",
            "Oil for cooking"
        ],
        instructions: [
            "Pound chicken to even thickness.",
            "Season with salt and pepper.",
            "Cook in oil until 165°F internal temp.",
            "Toast buns if desired.",
            "Add cheese to chicken in last minute.",
            "Assemble with lettuce, tomato, and condiments.",
            "Serve immediately."
        ]
    },
    "Beef Chili": {
        prepTime: "15 mins",
        cookTime: "1 hour",
        difficulty: "Easy",
        servings: "8",
        ingredients: [
            "3 lbs beef chuck, cubed",
            "2 cans diced tomatoes",
            "2 cans kidney beans",
            "2 onions, diced",
            "4 cloves garlic",
            "3 tbsp chili powder",
            "2 tsp cumin",
            "Beer (optional)"
        ],
        instructions: [
            "Brown beef in large pot.",
            "Add onions and garlic.",
            "Add spices and cook 1 minute.",
            "Add tomatoes, beans, and beer.",
            "Bring to boil, then simmer 45 minutes.",
            "Stir occasionally.",
            "Serve with cornbread."
        ]
    },
    "Chicken Salad": {
        prepTime: "15 mins",
        cookTime: "0 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "3 cups cooked chicken, diced",
            "1/2 cup mayonnaise",
            "2 celery stalks, diced",
            "1/4 cup red onion, diced",
            "2 tbsp lemon juice",
            "1/4 cup chopped grapes",
            "Salt and pepper",
            "Bread or crackers"
        ],
        instructions: [
            "Mix chicken with mayo and lemon juice.",
            "Add celery, onion, and grapes.",
            "Season with salt and pepper.",
            "Chill for 30 minutes.",
            "Serve on bread or with crackers."
        ]
    },
    "Hot Dogs": {
        prepTime: "5 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "8 hot dogs",
            "8 hot dog buns",
            "Mustard, ketchup, relish",
            "Diced onions",
            "Sauerkraut (optional)"
        ],
        instructions: [
            "Boil water in large pot.",
            "Add hot dogs and cook 5-7 minutes.",
            "Or grill over medium heat.",
            "Warm buns in toaster or oven.",
            "Place dogs in buns.",
            "Add desired toppings.",
            "Serve immediately."
        ]
    },
    "Chicken Soup": {
        prepTime: "15 mins",
        cookTime: "45 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: [
            "1 whole chicken",
            "10 cups water",
            "3 carrots, sliced",
            "3 celery stalks",
            "1 onion, diced",
            "2 bay leaves",
            "Salt and pepper",
            "Fresh herbs"
        ],
        instructions: [
            "Place chicken in large pot with water.",
            "Bring to boil, skim foam.",
            "Add vegetables and bay leaves.",
            "Simmer 30 minutes until chicken is tender.",
            "Remove chicken, shred meat.",
            "Return meat to pot.",
            "Season and serve hot."
        ]
    },
    "BLT Sandwich": {
        prepTime: "10 mins",
        cookTime: "5 mins",
        difficulty: "Easy",
        servings: "2",
        ingredients: [
            "6 strips bacon",
            "4 slices bread",
            "2 large tomatoes",
            "Lettuce leaves",
            "Mayonnaise",
            "Salt and pepper"
        ],
        instructions: [
            "Cook bacon until crispy.",
            "Toast bread slices.",
            "Slice tomatoes thick.",
            "Spread mayo on toast.",
            "Layer bacon, lettuce, and tomato.",
            "Season tomato with salt and pepper.",
            "Close sandwich and serve."
        ]
    }
'@

$newContent = $content.Substring(0, $insertionPoint) + "," + $newRecipes + "`n" + $content.Substring($insertionPoint)
$newContent | Set-Content "script.js"

Write-Host "Successfully added Batch 3: Breakfast & Comfort Foods (15 recipes)"
Write-Host "Total recipes now: ~70"
Write-Host "Remaining: ~165" 