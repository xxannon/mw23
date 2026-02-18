# Add high-protein recipes to meal data array
$content = Get-Content "script.js" -Raw
Write-Host "🏋️ ADDING HIGH-PROTEIN RECIPES TO MEAL DATA ARRAY! 🏋️"

# Find the end of the main meals array (before appetizers)
$insertPoint = $content.IndexOf('    ],' + [Environment]::NewLine + '    appetizers: [')
if ($insertPoint -eq -1) {
    Write-Host "❌ Could not find meal data insertion point!"
    exit 1
}

# Add the 10 new high-protein recipes to the meal data
$newMealData = @'
,
        { name: "Grilled Chicken Protein Bowl", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Protein-Packed Egg White Scramble", emoji: "🍳", dietary: ["vegetarian", "healthy", "high-protein", "low-carb"] },
        { name: "Lean Turkey and Vegetable Meatballs", emoji: "🦃", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "High-Protein Greek Yogurt Parfait", emoji: "🥣", dietary: ["vegetarian", "gluten-free", "healthy", "high-protein", "low-carb"] },
        { name: "Baked Cod with Protein Vegetables", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Protein-Rich Lentil and Chickpea Salad", emoji: "🥗", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Lean Beef and Quinoa Stuffed Peppers", emoji: "🫑", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "High-Protein Tuna and White Bean Salad", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Protein-Packed Cottage Cheese Bowl", emoji: "🥣", dietary: ["vegetarian", "gluten-free", "healthy", "high-protein", "low-carb"] },
        { name: "Grilled Salmon with Protein-Rich Sides", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] }
'@

$newContent = $content.Substring(0, $insertPoint) + $newMealData + "`n" + $content.Substring($insertPoint)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ SUCCESS! Added high-protein recipes to meal data array!"
Write-Host "🏋️ These recipes will now appear in dietary filtering"
Write-Host "🥗 Perfect for users looking for healthy, high-protein options"
Write-Host ""
Write-Host "Added recipes with proper dietary tags:"
Write-Host "- All tagged as 'healthy' and 'high-protein'"
Write-Host "- Most also tagged as 'low-carb' for keto dieters"
Write-Host "- Vegetarian options properly tagged"
Write-Host "- Dairy-free options marked appropriately" 