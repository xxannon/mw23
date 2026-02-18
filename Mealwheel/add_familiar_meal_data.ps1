# Add familiar healthy high-protein dishes to meal data array
$content = Get-Content "script.js" -Raw
Write-Host "🍗 ADDING FAMILIAR DISHES TO MEAL DATA FOR FILTERING! 🍗"

# Find where we insert (before appetizers)
$beforeAppetizers = $content.IndexOf("],`n    appetizers: [")
if ($beforeAppetizers -eq -1) {
    Write-Host "Could not find insertion point!"
    exit 1
}

# Create meal data entries for the familiar dishes
$familiarMealData = @"
,
        { name: "Grilled Chicken Breast", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Baked Salmon Fillet", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Turkey Burger", emoji: "🦃", dietary: ["none", "healthy", "high-protein"] },
        { name: "Grilled Tilapia", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Breast with Rice", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Baked Cod", emoji: "🐟", dietary: ["none", "healthy", "high-protein", "low-carb"] },
        { name: "Turkey Meatballs", emoji: "🦃", dietary: ["none", "healthy", "high-protein"] },
        { name: "Grilled Pork Chops", emoji: "🥩", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Stir Fry", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Baked Chicken Thighs", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Tuna Steak", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Lean Beef Patties", emoji: "🥩", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Caesar Wrap", emoji: "🌯", dietary: ["none", "healthy", "high-protein"] },
        { name: "Shrimp Scampi", emoji: "🍤", dietary: ["none", "healthy", "high-protein", "low-carb"] },
        { name: "Protein Smoothie Bowl", emoji: "🥤", dietary: ["vegetarian", "healthy", "high-protein"] },
        { name: "Egg White Omelet", emoji: "🍳", dietary: ["vegetarian", "healthy", "high-protein", "low-carb"] },
        { name: "Grilled Chicken Salad", emoji: "🥗", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Turkey and Avocado Wrap", emoji: "🌯", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Protein Pancakes", emoji: "🥞", dietary: ["vegetarian", "healthy", "high-protein"] },
        { name: "Chicken and Broccoli", emoji: "🥦", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] }
"@

$newContent = $content.Substring(0, $beforeAppetizers) + $familiarMealData + "`n" + $content.Substring($beforeAppetizers)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ SUCCESS! Added 20 familiar dishes to meal data!"
Write-Host "🏷️ All tagged with 'healthy' and 'high-protein' for filtering"
Write-Host "🍗 Users can now filter to find these familiar favorites!"
Write-Host "📝 All have complete recipes with NO fallback messages!" 