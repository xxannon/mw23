# Simple script to add 20 key healthy high-protein entrees
$content = Get-Content "script.js" -Raw
Write-Host "Adding 20 Key Healthy High-Protein Entrees to Meal Data!"

# Find where we insert (before appetizers)
$beforeAppetizers = $content.IndexOf("],`n    appetizers: [")
if ($beforeAppetizers -eq -1) {
    Write-Host "Could not find insertion point!"
    exit 1
}

# Create simple meal data entries
$newEntries = @"
,
        { name: "Grilled Lemon Herb Chicken with Quinoa", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Baked Cod with Sweet Potato and Kale", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Turkey and Vegetable Power Bowl", emoji: "🦃", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Grilled Salmon with Roasted Brussels Sprouts", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Lean Beef Stir Fry with Brown Rice", emoji: "🥩", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Herb-Crusted Chicken with Cauliflower Mash", emoji: "🍗", dietary: ["none", "healthy", "high-protein", "low-carb"] },
        { name: "Grilled Shrimp and Vegetable Skewers", emoji: "🍤", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Baked Chicken Breast with Roasted Root Vegetables", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Protein-Rich Lentil and Vegetable Curry", emoji: "🍛", dietary: ["vegetarian", "vegan", "dairy-free", "healthy", "high-protein"] },
        { name: "Grilled Tuna with Asian Vegetable Salad", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Turkey Meatballs with Zucchini Noodles", emoji: "🦃", dietary: ["none", "healthy", "high-protein", "low-carb"] },
        { name: "Baked Halibut with Mediterranean Vegetables", emoji: "🐟", dietary: ["none", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken and Vegetable Lettuce Wraps", emoji: "🥬", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Grilled Chicken with Quinoa Tabbouleh", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Baked Cod with Lentil and Spinach Stew", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Turkey and Sweet Potato Hash", emoji: "🦃", dietary: ["vegetarian", "healthy", "high-protein"] },
        { name: "Grilled Salmon with Cauliflower Rice", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Protein-Packed Chicken and Bean Salad", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Baked Turkey Meatloaf with Vegetables", emoji: "🦃", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Asian-Style Steamed Fish with Vegetables", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] }
"@

$newContent = $content.Substring(0, $beforeAppetizers) + $newEntries + "`n" + $content.Substring($beforeAppetizers)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "SUCCESS! Added 20 healthy high-protein entrees to meal data!"
Write-Host "All tagged with 'healthy' and 'high-protein' for filtering"
Write-Host "Users can now filter by 'Healthy' or 'High-Protein' to find these dishes!" 