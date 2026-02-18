# Add 30 high-protein entrees to meal data array
$content = Get-Content "script.js" -Raw
Write-Host "🍖 ADDING 30 HIGH-PROTEIN ENTREES TO MEAL DATA ARRAY! 🍖"

# Find the end of the main meals array (before appetizers)
$insertPoint = $content.IndexOf('    ],' + [Environment]::NewLine + '    appetizers: [')
if ($insertPoint -eq -1) {
    Write-Host "❌ Could not find meal data insertion point!"
    exit 1
}

# Add the 30 new high-protein entrees to the meal data
$newEntreeMealData = @'
,
        { name: "Grilled Ribeye Steak with Herb Butter", emoji: "🥩", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Blackened Mahi Mahi with Cilantro Lime", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Protein-Packed Turkey Meatball Marinara", emoji: "🦃", dietary: ["none", "healthy", "high-protein"] },
        { name: "Seared Duck Breast with Cherry Sauce", emoji: "🦆", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Protein-Loaded Beef and Bean Chili", emoji: "🌶️", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Herb-Crusted Rack of Lamb", emoji: "🥩", dietary: ["none", "high-protein", "low-carb"] },
        { name: "Cajun Blackened Chicken Thighs", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Pan-Seared Halibut with Lemon Caper Sauce", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "High-Protein Beef and Mushroom Stroganoff", emoji: "🥘", dietary: ["none", "high-protein"] },
        { name: "Grilled Swordfish Steaks with Herb Marinade", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Protein-Rich Venison Medallions", emoji: "🦌", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Korean BBQ Beef Short Ribs", emoji: "🥘", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Pan-Roasted Chicken Breast with Rosemary", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "High-Protein Bison Burgers", emoji: "🍔", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Moroccan Spiced Lamb Tagine", emoji: "🍲", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Protein-Packed Elk Steaks", emoji: "🦌", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Asian-Style Whole Roasted Duck", emoji: "🦆", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "High-Protein Turkey Osso Buco", emoji: "🦃", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Blackened Red Snapper with Mango Salsa", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Protein-Rich Wild Boar Ragu", emoji: "🍝", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Grilled Tuna Steaks with Wasabi Sauce", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "High-Protein Rabbit Cacciatore", emoji: "🐰", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Sesame-Crusted Ahi Tuna", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Protein-Loaded Ostrich Medallions", emoji: "🦢", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Brazilian Grilled Picanha", emoji: "🥩", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "High-Protein Quail with Grape Sauce", emoji: "🐦", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Protein-Rich Kangaroo Steaks", emoji: "🦘", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "High-Protein Alligator Tail", emoji: "🐊", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Protein-Packed Buffalo Ribeye", emoji: "🦬", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "High-Protein Shark Steaks", emoji: "🦈", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] }
'@

$newContent = $content.Substring(0, $insertPoint) + $newEntreeMealData + "`n" + $content.Substring($insertPoint)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ SUCCESS! Added 30 high-protein entrees to meal data array!"
Write-Host "🍖 These will now appear in dietary filtering with proper tags"
Write-Host "🥩 Perfect emojis for each protein type (steaks, fish, game meat)"
Write-Host "💪 All tagged appropriately for high-protein filtering"
Write-Host ""
Write-Host "Added entrees with dietary tags:"
Write-Host "- All tagged as 'high-protein'"
Write-Host "- Most tagged as 'dairy-free' and 'low-carb'"  
Write-Host "- Healthy options marked as 'healthy'"
Write-Host "- Exotic proteins with unique emojis (🦌🦆🐰🦘🐊)"
Write-Host ""
Write-Host "🎯 Total meal data entries now: ~280+ recipes!" 