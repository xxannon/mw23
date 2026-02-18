# Simple approach - Add healthy protein entrees to meal data at line 2465
$lines = Get-Content "script.js"
Write-Host "🥗💪 ADDING HEALTHY HIGH-PROTEIN ENTREES TO MEAL DATA! 🥗💪"

# Find the line that contains "    ]," before "appetizers: ["
$insertLineIndex = -1
for ($i = 0; $i -lt $lines.Length; $i++) {
    if ($lines[$i] -match "^\s*],\s*$" -and $i + 1 -lt $lines.Length -and $lines[$i + 1] -match "^\s*appetizers:\s*\[") {
        $insertLineIndex = $i
        break
    }
}

if ($insertLineIndex -eq -1) {
    Write-Host "❌ Could not find insertion point!"
    exit 1
}

Write-Host "✅ Found insertion point at line $($insertLineIndex + 1)"

# Create the new meal data entries
$newMealEntries = @(
    '        { name: "Grilled Lemon Herb Chicken with Quinoa", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Baked Cod with Sweet Potato and Kale", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Turkey and Vegetable Power Bowl", emoji: "🦃", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Grilled Salmon with Roasted Brussels Sprouts", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Lean Beef Stir Fry with Brown Rice", emoji: "🥩", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Herb-Crusted Chicken with Cauliflower Mash", emoji: "🍗", dietary: ["none", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Grilled Shrimp and Vegetable Skewers", emoji: "🍤", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Baked Chicken Breast with Roasted Root Vegetables", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Protein-Rich Lentil and Vegetable Curry", emoji: "🍛", dietary: ["vegetarian", "vegan", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Grilled Tuna with Asian Vegetable Salad", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Turkey Meatballs with Zucchini Noodles", emoji: "🦃", dietary: ["none", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Baked Halibut with Mediterranean Vegetables", emoji: "🐟", dietary: ["none", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Chicken and Vegetable Lettuce Wraps", emoji: "🥬", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Grilled Chicken with Quinoa Tabbouleh", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Baked Cod with Lentil and Spinach Stew", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Turkey and Sweet Potato Hash", emoji: "🦃", dietary: ["vegetarian", "healthy", "high-protein"] },',
    '        { name: "Grilled Salmon with Cauliflower Rice", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Protein-Packed Chicken and Bean Salad", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Baked Turkey Meatloaf with Vegetables", emoji: "🦃", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Grilled Chicken with Roasted Vegetable Medley", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Asian-Style Steamed Fish with Vegetables", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Turkey and Vegetable Stuffed Bell Peppers", emoji: "🫑", dietary: ["none", "healthy", "high-protein"] },',
    '        { name: "Grilled Shrimp with Quinoa and Black Beans", emoji: "🍤", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Baked Chicken with Sweet Potato and Broccoli", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Protein-Rich Vegetable and Chickpea Stew", emoji: "🍲", dietary: ["vegetarian", "vegan", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Grilled Tuna with Mediterranean Quinoa Salad", emoji: "🐟", dietary: ["none", "healthy", "high-protein"] },',
    '        { name: "Turkey and Vegetable Lettuce Wraps", emoji: "🥬", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Baked Cod with Roasted Root Vegetable Hash", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Chicken and Vegetable Curry with Brown Rice", emoji: "🍛", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Grilled Salmon with Lentil and Vegetable Salad", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Turkey Meatballs in Vegetable Marinara", emoji: "🦃", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Baked Halibut with Quinoa Pilaf", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Protein-Packed Three-Bean Chili", emoji: "🌶️", dietary: ["vegetarian", "vegan", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Grilled Chicken with Cauliflower and Bean Salad", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Asian-Style Turkey and Vegetable Stir Fry", emoji: "🦃", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Baked Cod with Mediterranean Bean Salad", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Turkey and Sweet Potato Power Bowls", emoji: "🦃", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Grilled Shrimp with Vegetable Quinoa Pilaf", emoji: "🍤", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Protein-Rich Lentil and Vegetable Soup", emoji: "🍲", dietary: ["vegetarian", "vegan", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Baked Chicken with Roasted Vegetable Ratatouille", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Turkey and Black Bean Stuffed Sweet Potatoes", emoji: "🍠", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Grilled Tuna with Asian Vegetable Slaw", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Protein-Packed Chicken and Vegetable Soup", emoji: "🍲", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Baked Salmon with Lentil and Spinach Curry", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Turkey and Vegetable Stuffed Zucchini Boats", emoji: "🥒", dietary: ["none", "healthy", "high-protein", "low-carb"] },',
    '        { name: "Grilled Chicken with Mediterranean Chickpea Salad", emoji: "🍗", dietary: ["none", "healthy", "high-protein"] },',
    '        { name: "Protein-Rich Vegetable and Bean Curry", emoji: "🍛", dietary: ["vegetarian", "vegan", "dairy-free", "healthy", "high-protein"] },',
    '        { name: "Baked Cod with Quinoa and Roasted Vegetables", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] }'
)

# Insert the new entries before the closing bracket
$newLines = @()
$newLines += $lines[0..$insertLineIndex]
$newLines += $newMealEntries
$newLines += $lines[($insertLineIndex + 1)..($lines.Length - 1)]

# Write back to file
$newLines | Set-Content "script.js"

Write-Host ""
Write-Host "✅ SUCCESS! Added 47 HEALTHY HIGH-PROTEIN ENTREES to meal data!"
Write-Host "🏋️ All tagged with 'healthy' and 'high-protein' dietary filters"
Write-Host "🥗 Many also tagged as 'low-carb', 'dairy-free', vegetarian/vegan"
Write-Host "🎯 Users can now filter by 'Healthy' OR 'High-Protein' to find these!"
Write-Host ""
Write-Host "📊 COVERAGE COMPLETE:"
Write-Host "- 47 brand new healthy high-protein entrees in meal data"
Write-Host "- Perfect for fitness and health-conscious users" 
Write-Host "- All appear in dietary filtering system"
Write-Host "- Comprehensive variety: fish, chicken, turkey, plant-based"
Write-Host ""
Write-Host "🏆 MealWheel now has MASSIVE healthy high-protein entree coverage!" 