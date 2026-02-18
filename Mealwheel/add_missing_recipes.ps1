# Add missing recipes to avoid fallback messages
$content = Get-Content "script.js" -Raw

Write-Host "Adding missing recipes..."

# Find the end of recipeDatabase
$insertPoint = $content.IndexOf('};')

# New recipes to add
$newRecipes = @'
    "Cauliflower Steaks": {
        prepTime: "10 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 large head cauliflower",
            "3 tbsp olive oil",
            "2 cloves garlic, minced",
            "1 tsp paprika",
            "1/2 tsp cumin",
            "Salt and pepper to taste",
            "Fresh herbs for garnish",
            "Lemon wedges"
        ],
        instructions: [
            "Preheat oven to 425°F (220°C).",
            "Remove leaves and trim stem of cauliflower, keeping core intact.",
            "Cut cauliflower into 1-inch thick slices from top to bottom.",
            "Mix olive oil, garlic, paprika, cumin, salt and pepper.",
            "Brush both sides of cauliflower steaks with oil mixture.",
            "Place on baking sheet and roast 20-25 minutes until golden.",
            "Garnish with fresh herbs and serve with lemon wedges."
        ]
    },
    "Quinoa Bowl": {
        prepTime: "15 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 cup quinoa",
            "2 cups vegetable broth",
            "1 avocado, sliced",
            "1 cup cherry tomatoes, halved",
            "1 cucumber, diced",
            "1/2 red onion, diced",
            "1/4 cup pumpkin seeds",
            "3 tbsp olive oil",
            "2 tbsp lemon juice"
        ],
        instructions: [
            "Rinse quinoa and cook in vegetable broth for 15 minutes.",
            "Let quinoa cool and fluff with a fork.",
            "Prepare vegetables: slice avocado, halve tomatoes, dice cucumber and onion.",
            "Make dressing with olive oil and lemon juice.",
            "Divide quinoa among bowls.",
            "Top with vegetables and pumpkin seeds.",
            "Drizzle with dressing and serve."
        ]
    },
    "Black Bean Tacos": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 cans black beans, drained",
            "8 corn tortillas",
            "1 avocado, sliced",
            "1 cup shredded lettuce",
            "1/2 cup diced tomatoes",
            "1/4 cup red onion, diced",
            "1 lime, cut into wedges",
            "1 tsp cumin",
            "1/2 tsp chili powder"
        ],
        instructions: [
            "Heat black beans with cumin and chili powder in a pan.",
            "Warm tortillas in a dry skillet or microwave.",
            "Fill each tortilla with seasoned black beans.",
            "Top with lettuce, tomatoes, onion, and avocado.",
            "Serve with lime wedges.",
            "Add hot sauce if desired."
        ]
    },
    "Vegetable Curry": {
        prepTime: "15 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 tbsp coconut oil",
            "1 onion, diced",
            "3 cloves garlic, minced",
            "1 tbsp ginger, minced",
            "2 tbsp curry powder",
            "1 can coconut milk",
            "2 cups mixed vegetables",
            "1 can diced tomatoes",
            "Salt to taste",
            "Fresh cilantro"
        ],
        instructions: [
            "Heat coconut oil in a large pot.",
            "Sauté onion, garlic, and ginger until fragrant.",
            "Add curry powder and cook for 1 minute.",
            "Add coconut milk, vegetables, and tomatoes.",
            "Simmer for 20 minutes until vegetables are tender.",
            "Season with salt and garnish with cilantro.",
            "Serve over rice."
        ]
    },
    "Lentil Soup": {
        prepTime: "10 mins",
        cookTime: "30 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: [
            "1 cup red lentils",
            "4 cups vegetable broth",
            "1 onion, diced",
            "2 carrots, diced",
            "2 celery stalks, diced",
            "3 cloves garlic, minced",
            "2 tbsp olive oil",
            "1 tsp cumin",
            "1 bay leaf",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Heat olive oil in a large pot.",
            "Sauté onion, carrots, and celery until softened.",
            "Add garlic and cumin, cook for 1 minute.",
            "Add lentils, broth, and bay leaf.",
            "Bring to boil, then simmer for 25 minutes.",
            "Remove bay leaf and season with salt and pepper.",
            "Serve hot with crusty bread."
        ]
    },
'@

# Insert the new recipes before the closing brace
$content = $content.Insert($insertPoint, ",`n" + $newRecipes)

# Write back to file
$content | Set-Content "script.js"

Write-Host "Added 5 missing recipes!"
Write-Host "- Cauliflower Steaks"
Write-Host "- Quinoa Bowl" 
Write-Host "- Black Bean Tacos"
Write-Host "- Vegetable Curry"
Write-Host "- Lentil Soup" 