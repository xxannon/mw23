# PowerShell script to add nutrition display functionality to script.js

$scriptPath = "script.js"
$content = Get-Content $scriptPath -Raw

# Find the insertion point after recipe metadata
$insertionPoint = "        elements.servings.textContent = recipe.servings;"

# The nutrition display code to insert
$nutritionCode = @"
        
        // Display nutrition information if available
        const nutritionSection = document.getElementById('nutrition-section');
        if (recipe.nutrition) {
            nutritionSection.style.display = 'block';
            
            // Basic nutrition facts
            document.getElementById('calories').textContent = recipe.nutrition.calories || 'N/A';
            document.getElementById('protein').textContent = recipe.nutrition.protein || 'N/A';
            document.getElementById('carbs').textContent = recipe.nutrition.carbs || 'N/A';
            document.getElementById('fat').textContent = recipe.nutrition.fat || 'N/A';
            document.getElementById('fiber').textContent = recipe.nutrition.fiber || 'N/A';
            document.getElementById('sodium').textContent = recipe.nutrition.sodium || 'N/A';
            
            // Additional nutrition info (vitamins, minerals, etc.)
            const nutritionExtras = document.getElementById('nutrition-extras');
            nutritionExtras.innerHTML = '';
            
            const extraNutrients = ['sugar', 'cholesterol', 'omega3', 'vitaminD', 'vitaminC', 'iron', 'vitaminB6', 'niacin'];
            extraNutrients.forEach(nutrient => {
                if (recipe.nutrition[nutrient]) {
                    const extraDiv = document.createElement('div');
                    extraDiv.className = 'nutrition-extra';
                    extraDiv.textContent = `${nutrient.replace(/([A-Z])/g, ' $1').replace(/^./, str => str.toUpperCase())}: ${recipe.nutrition[nutrient]}`;
                    nutritionExtras.appendChild(extraDiv);
                }
            });
        } else {
            nutritionSection.style.display = 'none';
        }
"@

# Insert the nutrition code after the insertion point
$updatedContent = $content -replace [regex]::Escape($insertionPoint), "$insertionPoint$nutritionCode"

# Also add nutrition hiding for fallback recipes
$fallbackPoint = "        elements.servings.textContent = `"2-4`";"
$fallbackNutritionCode = @"
        
        // Hide nutrition section for fallback recipes
        document.getElementById('nutrition-section').style.display = 'none';
"@

$updatedContent = $updatedContent -replace [regex]::Escape($fallbackPoint), "$fallbackPoint$fallbackNutritionCode"

# Write the updated content back to the file
Set-Content -Path $scriptPath -Value $updatedContent -Encoding UTF8

Write-Host "Added nutrition display functionality to script.js"
Write-Host "Nutrition information will now display for recipes that have nutrition data" 