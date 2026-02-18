# HIGH-PROTEIN HEALTHY BATCH - Add 10 protein-rich, healthy recipes
$content = Get-Content "script.js" -Raw
Write-Host "🏋️ ADDING 10 HIGH-PROTEIN HEALTHY RECIPES! 🏋️"

# Find insertion point (before closing brace of recipeDatabase)
$insertPoint = $content.IndexOf('};' + [Environment]::NewLine + [Environment]::NewLine + '// Meal data for different categories')
if ($insertPoint -eq -1) {
    Write-Host "❌ Could not find insertion point!"
    exit 1
}

# 10 high-protein, healthy recipes with detailed instructions
$healthyProteinRecipes = @'
,
    "Grilled Chicken Protein Bowl": {
        prepTime: "15 mins", cookTime: "20 mins", difficulty: "Easy", servings: "2",
        ingredients: ["chicken breast", "quinoa", "broccoli", "sweet potato", "avocado", "lemon"],
        instructions: ["Season and grill chicken breast until 165°F.", "Cook quinoa in broth for extra flavor.", "Steam broccoli until bright green.", "Roast sweet potato cubes at 400°F for 20 mins.", "Assemble bowls with all components and sliced avocado."]
    },
    "Protein-Packed Egg White Scramble": {
        prepTime: "10 mins", cookTime: "8 mins", difficulty: "Easy", servings: "2",
        ingredients: ["egg whites", "spinach", "mushrooms", "bell peppers", "feta cheese", "herbs"],
        instructions: ["Sauté mushrooms and peppers until tender.", "Add spinach and cook until wilted.", "Pour in egg whites and scramble gently.", "Top with crumbled feta and fresh herbs.", "Serve immediately for best texture."]
    },
    "Lean Turkey and Vegetable Meatballs": {
        prepTime: "20 mins", cookTime: "25 mins", difficulty: "Medium", servings: "4",
        ingredients: ["lean ground turkey", "zucchini", "carrots", "oats", "egg white", "herbs"],
        instructions: ["Grate zucchini and carrots finely.", "Mix turkey with vegetables, oats, and egg white.", "Form into 20 small meatballs.", "Bake at 375°F for 25 mins until cooked through.", "Serve with marinara or in salads."]
    },
    "High-Protein Greek Yogurt Parfait": {
        prepTime: "10 mins", cookTime: "0 mins", difficulty: "Easy", servings: "2",
        ingredients: ["Greek yogurt", "protein powder", "berries", "nuts", "chia seeds", "honey"],
        instructions: ["Mix Greek yogurt with vanilla protein powder.", "Layer yogurt with fresh berries in glasses.", "Sprinkle with chopped nuts and chia seeds.", "Drizzle with honey if desired.", "Chill for 30 mins before serving."]
    },
    "Baked Cod with Protein Vegetables": {
        prepTime: "15 mins", cookTime: "20 mins", difficulty: "Easy", servings: "4",
        ingredients: ["cod fillets", "asparagus", "brussels sprouts", "edamame", "olive oil", "lemon"],
        instructions: ["Preheat oven to 400°F.", "Season cod with herbs and lemon.", "Toss vegetables with olive oil and salt.", "Bake fish and vegetables together for 20 mins.", "Serve with lemon wedges."]
    },
    "Protein-Rich Lentil and Chickpea Salad": {
        prepTime: "20 mins", cookTime: "25 mins", difficulty: "Easy", servings: "4",
        ingredients: ["red lentils", "chickpeas", "cucumber", "tomatoes", "hemp seeds", "tahini dressing"],
        instructions: ["Cook lentils until tender, about 15 mins.", "Drain and rinse chickpeas.", "Dice cucumber and tomatoes.", "Combine all ingredients in large bowl.", "Dress with tahini mixture and sprinkle hemp seeds."]
    },
    "Lean Beef and Quinoa Stuffed Peppers": {
        prepTime: "25 mins", cookTime: "35 mins", difficulty: "Medium", servings: "4",
        ingredients: ["lean ground beef", "quinoa", "bell peppers", "black beans", "tomatoes", "low-fat cheese"],
        instructions: ["Cook quinoa and let cool.", "Brown lean beef with minimal oil.", "Mix beef, quinoa, beans, and diced tomatoes.", "Hollow out bell peppers and stuff with mixture.", "Top with cheese and bake 375°F for 25 mins."]
    },
    "High-Protein Tuna and White Bean Salad": {
        prepTime: "15 mins", cookTime: "0 mins", difficulty: "Easy", servings: "3",
        ingredients: ["canned tuna in water", "white beans", "arugula", "hard-boiled eggs", "olive oil", "balsamic vinegar"],
        instructions: ["Drain tuna and white beans thoroughly.", "Chop hard-boiled eggs.", "Arrange arugula on plates.", "Top with tuna, beans, and eggs.", "Drizzle with olive oil and balsamic vinegar."]
    },
    "Protein-Packed Cottage Cheese Bowl": {
        prepTime: "10 mins", cookTime: "0 mins", difficulty: "Easy", servings: "1",
        ingredients: ["low-fat cottage cheese", "almonds", "pumpkin seeds", "berries", "protein granola", "cinnamon"],
        instructions: ["Scoop cottage cheese into bowl.", "Top with mixed berries and nuts.", "Sprinkle protein granola for crunch.", "Add pumpkin seeds for extra protein.", "Dust with cinnamon and serve chilled."]
    },
    "Grilled Salmon with Protein-Rich Sides": {
        prepTime: "15 mins", cookTime: "15 mins", difficulty: "Medium", servings: "4",
        ingredients: ["salmon fillets", "edamame", "quinoa", "hemp hearts", "lemon", "dill"],
        instructions: ["Season salmon with herbs and lemon.", "Grill 6 mins per side until flaky.", "Cook quinoa in vegetable broth.", "Steam edamame until tender.", "Serve salmon over quinoa with edamame, sprinkle hemp hearts."]
    }
'@

$newContent = $content.Substring(0, $insertPoint) + $healthyProteinRecipes + "`n" + $content.Substring($insertPoint)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ SUCCESS! Added 10 high-protein, healthy recipes!"
Write-Host "🏋️ Each recipe includes detailed prep and cooking instructions"
Write-Host "💪 All recipes focus on lean proteins and nutritious ingredients"
Write-Host "🥗 Perfect for fitness enthusiasts and health-conscious users"
Write-Host ""
Write-Host "New recipes added:"
Write-Host "1. Grilled Chicken Protein Bowl"
Write-Host "2. Protein-Packed Egg White Scramble"
Write-Host "3. Lean Turkey and Vegetable Meatballs"
Write-Host "4. High-Protein Greek Yogurt Parfait"
Write-Host "5. Baked Cod with Protein Vegetables"
Write-Host "6. Protein-Rich Lentil and Chickpea Salad"
Write-Host "7. Lean Beef and Quinoa Stuffed Peppers"
Write-Host "8. High-Protein Tuna and White Bean Salad"
Write-Host "9. Protein-Packed Cottage Cheese Bowl"
Write-Host "10. Grilled Salmon with Protein-Rich Sides" 