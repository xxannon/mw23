# Add first batch of 10 popular missing recipes
$content = Get-Content "script.js" -Raw

Write-Host "Adding Batch 1: 10 Popular Recipes..."

# Find the exact insertion point before the closing brace of recipeDatabase
$insertionPoint = $content.LastIndexOf('};')

# New recipes batch 1 - Popular dishes people actually make
$newRecipes = @'
    "Hamburger and Fries": {
        prepTime: "15 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb ground beef",
            "4 hamburger buns",
            "4 slices cheese",
            "1 large onion, sliced",
            "2 tomatoes, sliced",
            "Lettuce leaves",
            "2 lbs potatoes, cut into fries",
            "Vegetable oil for frying",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Cut potatoes into fries and soak in cold water for 30 minutes.",
            "Form ground beef into 4 patties, season with salt and pepper.",
            "Heat oil to 350°F and fry potatoes until golden brown.",
            "Cook burger patties on grill or skillet for 4-5 minutes per side.",
            "Add cheese to patties in last minute of cooking.",
            "Toast buns lightly.",
            "Assemble burgers with lettuce, tomato, onion, and patty.",
            "Serve immediately with hot fries."
        ]
    },
    "Pizza Margherita": {
        prepTime: "20 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 pizza dough (store-bought or homemade)",
            "1/2 cup pizza sauce",
            "8 oz fresh mozzarella, sliced",
            "2 tbsp olive oil",
            "Fresh basil leaves",
            "Salt and pepper to taste",
            "Cornmeal for dusting"
        ],
        instructions: [
            "Preheat oven to 500°F (260°C).",
            "Roll out pizza dough on floured surface.",
            "Transfer to pizza pan dusted with cornmeal.",
            "Spread pizza sauce evenly over dough.",
            "Arrange mozzarella slices on top.",
            "Drizzle with olive oil and season with salt and pepper.",
            "Bake for 12-15 minutes until crust is golden and cheese bubbles.",
            "Top with fresh basil leaves before serving."
        ]
    },
    "Chicken Wings": {
        prepTime: "10 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 lbs chicken wings",
            "1/2 cup hot sauce",
            "4 tbsp butter",
            "1 tbsp honey",
            "1 tsp garlic powder",
            "1/2 tsp paprika",
            "Salt and pepper to taste",
            "Celery sticks and blue cheese for serving"
        ],
        instructions: [
            "Preheat oven to 425°F (220°C).",
            "Pat wings dry and season with salt, pepper, garlic powder, and paprika.",
            "Arrange on baking sheet lined with parchment paper.",
            "Bake for 45 minutes, flipping halfway through.",
            "Melt butter and mix with hot sauce and honey.",
            "Toss cooked wings in sauce.",
            "Serve immediately with celery and blue cheese."
        ]
    },
    "Mac and Cheese": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: [
            "1 lb elbow macaroni",
            "4 tbsp butter",
            "4 tbsp flour",
            "3 cups milk",
            "3 cups shredded cheddar cheese",
            "1 cup shredded mozzarella",
            "1/2 tsp mustard powder",
            "Salt and pepper to taste",
            "1/2 cup breadcrumbs (optional)"
        ],
        instructions: [
            "Cook macaroni according to package directions, drain.",
            "In large pot, melt butter and whisk in flour.",
            "Gradually add milk, whisking constantly until smooth.",
            "Cook until thickened, about 5 minutes.",
            "Remove from heat, add cheeses and mustard powder.",
            "Stir until cheese melts completely.",
            "Add cooked macaroni and mix well.",
            "Top with breadcrumbs if desired and serve hot."
        ]
    },
    "French Toast": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "8 thick slices bread",
            "4 large eggs",
            "1/2 cup milk",
            "2 tbsp sugar",
            "1 tsp vanilla extract",
            "1/2 tsp cinnamon",
            "Pinch of salt",
            "Butter for cooking",
            "Maple syrup for serving"
        ],
        instructions: [
            "Whisk together eggs, milk, sugar, vanilla, cinnamon, and salt.",
            "Heat butter in large skillet over medium heat.",
            "Dip each bread slice in egg mixture, coating both sides.",
            "Cook bread slices for 2-3 minutes per side until golden brown.",
            "Keep cooked slices warm in 200°F oven.",
            "Serve hot with maple syrup and butter."
        ]
    },
    "Pancakes": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 cups all-purpose flour",
            "2 tbsp sugar",
            "2 tsp baking powder",
            "1 tsp salt",
            "2 large eggs",
            "1 3/4 cups milk",
            "4 tbsp melted butter",
            "1 tsp vanilla extract",
            "Butter for cooking"
        ],
        instructions: [
            "Mix flour, sugar, baking powder, and salt in large bowl.",
            "In separate bowl, whisk eggs, milk, melted butter, and vanilla.",
            "Pour wet ingredients into dry ingredients and stir until just combined.",
            "Heat griddle or large skillet over medium heat and butter lightly.",
            "Pour 1/4 cup batter for each pancake.",
            "Cook until bubbles form on surface, then flip and cook until golden.",
            "Serve hot with syrup and butter."
        ]
    },
    "Fried Chicken": {
        prepTime: "20 mins",
        cookTime: "25 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "1 whole chicken, cut into pieces",
            "2 cups buttermilk",
            "2 cups all-purpose flour",
            "2 tsp paprika",
            "1 tsp garlic powder",
            "1 tsp onion powder",
            "1 tsp salt",
            "1/2 tsp black pepper",
            "Vegetable oil for frying"
        ],
        instructions: [
            "Soak chicken pieces in buttermilk for at least 1 hour.",
            "Mix flour with all spices in large bowl.",
            "Heat oil to 350°F in large heavy pot or deep fryer.",
            "Remove chicken from buttermilk and dredge in seasoned flour.",
            "Fry chicken pieces for 12-15 minutes until golden brown and cooked through.",
            "Internal temperature should reach 165°F.",
            "Drain on paper towels and serve hot."
        ]
    },
    "BBQ Ribs": {
        prepTime: "15 mins",
        cookTime: "3 hours",
        difficulty: "Medium",
        servings: "4",
        ingredients: [
            "2 racks baby back ribs",
            "2 tbsp brown sugar",
            "1 tbsp paprika",
            "1 tsp garlic powder",
            "1 tsp onion powder",
            "1 tsp chili powder",
            "1 tsp salt",
            "1/2 tsp black pepper",
            "1 cup BBQ sauce"
        ],
        instructions: [
            "Preheat oven to 275°F (135°C).",
            "Remove membrane from back of ribs.",
            "Mix all dry ingredients for rub.",
            "Coat ribs generously with spice rub.",
            "Wrap ribs in foil and place on baking sheet.",
            "Bake for 2.5 hours until tender.",
            "Remove foil, brush with BBQ sauce.",
            "Broil for 5 minutes until caramelized."
        ]
    },
    "Lasagna": {
        prepTime: "30 mins",
        cookTime: "45 mins",
        difficulty: "Medium",
        servings: "8",
        ingredients: [
            "1 box lasagna noodles",
            "1 lb ground beef",
            "4 cups marinara sauce",
            "15 oz ricotta cheese",
            "3 cups mozzarella cheese, shredded",
            "1/2 cup Parmesan cheese, grated",
            "1 egg",
            "2 tbsp Italian seasoning",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Cook lasagna noodles according to package directions.",
            "Brown ground beef, add marinara sauce and simmer.",
            "Mix ricotta, egg, and Italian seasoning.",
            "Preheat oven to 375°F (190°C).",
            "Layer sauce, noodles, ricotta mixture, and mozzarella.",
            "Repeat layers, ending with mozzarella and Parmesan.",
            "Cover with foil and bake 25 minutes.",
            "Remove foil and bake 20 more minutes until bubbly."
        ]
    },
    "Meatloaf": {
        prepTime: "15 mins",
        cookTime: "1 hour",
        difficulty: "Easy",
        servings: "6",
        ingredients: [
            "2 lbs ground beef",
            "1 cup breadcrumbs",
            "1 onion, diced",
            "2 eggs",
            "1/2 cup milk",
            "2 tbsp Worcestershire sauce",
            "1 tbsp ketchup",
            "1 tsp salt",
            "1/2 tsp black pepper",
            "1/4 cup ketchup for glaze"
        ],
        instructions: [
            "Preheat oven to 350°F (175°C).",
            "Mix all ingredients except glaze ketchup in large bowl.",
            "Shape mixture into loaf and place in baking dish.",
            "Brush top with remaining ketchup.",
            "Bake for 1 hour until internal temperature reaches 160°F.",
            "Let rest 10 minutes before slicing.",
            "Serve with mashed potatoes and vegetables."
        ]
    },
'@

# Insert the new recipes before the closing brace
$newContent = $content.Substring(0, $insertionPoint) + "," + $newRecipes + "`n" + $content.Substring($insertionPoint)

# Write back to file
$newContent | Set-Content "script.js"

Write-Host "Successfully added Batch 1 recipes:"
Write-Host "- Hamburger and Fries"
Write-Host "- Pizza Margherita" 
Write-Host "- Chicken Wings"
Write-Host "- Mac and Cheese"
Write-Host "- French Toast"
Write-Host "- Pancakes"
Write-Host "- Fried Chicken"
Write-Host "- BBQ Ribs"
Write-Host "- Lasagna"
Write-Host "- Meatloaf"
Write-Host ""
Write-Host "Total recipes now: ~45"
Write-Host "Remaining to add: ~190" 