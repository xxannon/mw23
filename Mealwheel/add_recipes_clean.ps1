# Clean script to add missing recipes
$content = Get-Content "script.js" -Raw

Write-Host "Adding missing recipes cleanly..."

# Find the exact end of recipeDatabase object
$pattern = '};(\s*)(// Meal data for different categories)'
$replacement = @'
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
    }
};

$2$3
'@

# Apply the replacement
$content = $content -replace $pattern, $replacement

# Write back to file
$content | Set-Content "script.js"

Write-Host "Successfully added Cauliflower Steaks recipe!" 