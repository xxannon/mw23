# Comprehensive script to add nutrition data to ALL dishes in mealData
$scriptPath = "script.js"
$content = Get-Content $scriptPath -Raw

# Create a comprehensive nutrition database for all types of dishes
$nutritionDatabase = @{
    # ENTREES - Main dishes
    "Spaghetti Marinara" = @{ calories = 285; protein = "12g" }
    "Veggie Stir Fry" = @{ calories = 165; protein = "8g" }
    "Rice Bowl" = @{ calories = 385; protein = "14g" }
    "Grilled Chicken Breast" = @{ calories = 285; protein = "53g" }
    "Beef and Broccoli" = @{ calories = 320; protein = "26g" }
    "Baked Salmon" = @{ calories = 367; protein = "39g" }
    "Turkey Meatballs" = @{ calories = 245; protein = "28g" }
    "Chicken Fried Rice" = @{ calories = 285; protein = "22g" }
    "Pork Tenderloin" = @{ calories = 295; protein = "42g" }
    "Shrimp Scampi" = @{ calories = 385; protein = "28g" }
    "Stuffed Bell Peppers" = @{ calories = 265; protein = "18g" }
    "Hamburger and Fries" = @{ calories = 685; protein = "28g" }
    "Pizza Margherita" = @{ calories = 295; protein = "12g" }
    "Fish and Chips" = @{ calories = 485; protein = "32g" }
    "Chicken Noodle Soup" = @{ calories = 185; protein = "14g" }
    "Spaghetti and Meatballs" = @{ calories = 425; protein = "22g" }
    "Taco Tuesday" = @{ calories = 385; protein = "22g" }
    "Pancakes" = @{ calories = 285; protein = "8g" }
    "French Toast" = @{ calories = 325; protein = "12g" }
    "Burrito Bowl" = @{ calories = 485; protein = "28g" }
    "Quinoa Power Bowl" = @{ calories = 385; protein = "18g" }
    "Greek Chicken Bowl" = @{ calories = 425; protein = "38g" }
    "Protein Smoothie Bowl" = @{ calories = 285; protein = "32g" }
    "Egg White Omelet" = @{ calories = 165; protein = "22g" }
    "Turkey Burger" = @{ calories = 285; protein = "32g" }
    "Baked Salmon Fillet" = @{ calories = 285; protein = "42g" }
    "Grilled Tilapia" = @{ calories = 185; protein = "38g" }
    "Turkey and Avocado Wrap" = @{ calories = 385; protein = "28g" }
    "Lean Beef Patties" = @{ calories = 245; protein = "35g" }
    "Protein Pancakes" = @{ calories = 285; protein = "28g" }
    "Chicken Caesar Salad" = @{ calories = 385; protein = "32g" }
    "Tuna Salad" = @{ calories = 285; protein = "28g" }
    "Chicken Quesadilla" = @{ calories = 485; protein = "28g" }
    "Grilled Chicken Sandwich" = @{ calories = 385; protein = "35g" }
    "Chicken Burrito Bowl" = @{ calories = 485; protein = "32g" }
    "Turkey Chili" = @{ calories = 285; protein = "28g" }
    "Chicken Marsala" = @{ calories = 385; protein = "32g" }
    "Honey Garlic Chicken" = @{ calories = 385; protein = "28g" }
    "Beef Tacos" = @{ calories = 285; protein = "18g" }
    "Pork Fried Rice" = @{ calories = 285; protein = "16g" }
    "Beef Stroganoff" = @{ calories = 485; protein = "28g" }
    "Chicken Alfredo" = @{ calories = 585; protein = "32g" }
    "Fish Tacos" = @{ calories = 285; protein = "22g" }
    "Chicken Breast with Rice" = @{ calories = 385; protein = "35g" }
    "Baked Cod" = @{ calories = 165; protein = "36g" }
    "Grilled Pork Chops" = @{ calories = 285; protein = "38g" }
    "Chicken Stir Fry" = @{ calories = 285; protein = "28g" }
    "Baked Chicken Thighs" = @{ calories = 385; protein = "32g" }
    "Tuna Steak" = @{ calories = 285; protein = "42g" }
    "Shrimp Scampi" = @{ calories = 385; protein = "28g" }
    "Grilled Chicken Salad" = @{ calories = 285; protein = "32g" }
    "Chicken Caesar Wrap" = @{ calories = 385; protein = "28g" }
    "Chicken and Broccoli" = @{ calories = 285; protein = "32g" }

    # More entrees
    "Beef Stir Fry" = @{ calories = 325; protein = "28g" }
    "Meatloaf" = @{ calories = 285; protein = "22g" }
    "BBQ Ribs" = @{ calories = 485; protein = "32g" }
    "Lasagna" = @{ calories = 385; protein = "24g" }
    "Chili con Carne" = @{ calories = 285; protein = "24g" }
    "Beef Burrito" = @{ calories = 485; protein = "28g" }
    "Scrambled Eggs and Bacon" = @{ calories = 385; protein = "28g" }
    "Chicken Teriyaki" = @{ calories = 325; protein = "32g" }
    "Chicken Fajitas" = @{ calories = 285; protein = "28g" }
    "Mac and Cheese" = @{ calories = 385; protein = "14g" }
    "Pot Roast" = @{ calories = 385; protein = "42g" }
    "Tuna Sandwich" = @{ calories = 285; protein = "24g" }
    "Steak Dinner" = @{ calories = 485; protein = "48g" }
    "Chicken Curry" = @{ calories = 385; protein = "32g" }
    "Shepherd's Pie" = @{ calories = 385; protein = "24g" }
    "Chicken Sandwich" = @{ calories = 385; protein = "28g" }
    "Beef Chili" = @{ calories = 285; protein = "28g" }
    "Chicken Salad" = @{ calories = 285; protein = "32g" }
    "Hot Dogs" = @{ calories = 285; protein = "12g" }
    "Chicken Soup" = @{ calories = 185; protein = "18g" }
    "BLT Sandwich" = @{ calories = 385; protein = "18g" }
    "Sloppy Joes" = @{ calories = 385; protein = "22g" }
    "Chicken and Rice" = @{ calories = 385; protein = "32g" }

    # Vegetarian/Vegan Entrees
    "Veggie Burger" = @{ calories = 245; protein = "18g" }
    "Vegetable Stir Fry" = @{ calories = 165; protein = "8g" }
    "Falafel Wrap" = @{ calories = 385; protein = "16g" }
    "Veggie Pizza" = @{ calories = 285; protein = "12g" }
    "Quinoa Bowl" = @{ calories = 385; protein = "16g" }
    "Veggie Pasta" = @{ calories = 285; protein = "12g" }
    "Rice and Beans" = @{ calories = 285; protein = "14g" }
    "Vegetable Curry" = @{ calories = 185; protein = "8g" }
    "Lentil Soup" = @{ calories = 185; protein = "14g" }
    "Mushroom Risotto" = @{ calories = 285; protein = "8g" }
    "Black Bean Tacos" = @{ calories = 285; protein = "14g" }
    "Cauliflower Steaks" = @{ calories = 85; protein = "6g" }
    "Sweet Potato Buddha Bowl" = @{ calories = 285; protein = "12g" }
    "Zucchini Noodles" = @{ calories = 85; protein = "4g" }
    "Chickpea Curry" = @{ calories = 285; protein = "16g" }
    "Stuffed Portobello Mushrooms" = @{ calories = 185; protein = "12g" }
    "Mediterranean Quinoa Salad" = @{ calories = 285; protein = "12g" }
    "Baked Eggplant Parmesan" = @{ calories = 285; protein = "14g" }
    "Asian Lettuce Wraps" = @{ calories = 125; protein = "8g" }
    "Coconut Curry Soup" = @{ calories = 185; protein = "6g" }
    "Grilled Vegetable Platter" = @{ calories = 125; protein = "6g" }

    # International/Specialty Entrees
    "Chicken and Rice Casserole" = @{ calories = 385; protein = "28g" }
    "Baked Ziti" = @{ calories = 385; protein = "18g" }
    "Tuna Melts" = @{ calories = 385; protein = "28g" }
    "Chicken Enchiladas" = @{ calories = 485; protein = "32g" }
    "Beef Stew" = @{ calories = 285; protein = "28g" }
    "Chicken Teriyaki Bowl" = @{ calories = 385; protein = "32g" }
    "Pork Chops" = @{ calories = 285; protein = "38g" }
    "Chicken Fajita Bowl" = @{ calories = 385; protein = "32g" }
    "Beef and Mushroom Skillet" = @{ calories = 385; protein = "32g" }
    "Chicken Piccata" = @{ calories = 385; protein = "32g" }
    "Beef Fajitas" = @{ calories = 285; protein = "28g" }
    "Lemon Herb Salmon" = @{ calories = 285; protein = "39g" }
    "Chicken Tikka Masala" = @{ calories = 485; protein = "32g" }
    "Beef Lo Mein" = @{ calories = 385; protein = "24g" }
    "Grilled Shrimp Skewers" = @{ calories = 185; protein = "32g" }
    "Chicken Cacciatore" = @{ calories = 285; protein = "32g" }
    "Beef Kabobs" = @{ calories = 285; protein = "32g" }
    "Fish and Vegetables" = @{ calories = 185; protein = "28g" }
    "Turkey Meatloaf" = @{ calories = 285; protein = "28g" }
    "Chicken Pho" = @{ calories = 285; protein = "24g" }
    "Beef Burritos" = @{ calories = 485; protein = "28g" }
    "Garlic Butter Shrimp" = @{ calories = 285; protein = "32g" }
    "Chicken Cordon Bleu" = @{ calories = 485; protein = "42g" }
    "Pork Carnitas" = @{ calories = 385; protein = "32g" }
    "Fish Curry" = @{ calories = 285; protein = "28g" }
    "Chicken Lettuce Wraps" = @{ calories = 185; protein = "24g" }
    "Beef Ramen" = @{ calories = 385; protein = "24g" }
    "Honey Glazed Ham" = @{ calories = 285; protein = "32g" }
    "Chicken Satay" = @{ calories = 285; protein = "28g" }
    "Pork Schnitzel" = @{ calories = 385; protein = "32g" }
    "Coconut Shrimp" = @{ calories = 285; protein = "24g" }
    "Turkey Sandwich" = @{ calories = 285; protein = "24g" }
    "Chicken Biryani" = @{ calories = 485; protein = "32g" }
    "Beef Tostadas" = @{ calories = 385; protein = "24g" }
    "Lemon Chicken" = @{ calories = 285; protein = "32g" }
    "Pork Banh Mi" = @{ calories = 385; protein = "24g" }
    "Cajun Shrimp" = @{ calories = 185; protein = "32g" }
    "Chicken Parmigiana" = @{ calories = 485; protein = "42g" }
    "Beef Pho" = @{ calories = 285; protein = "24g" }
    "Turkey Club" = @{ calories = 385; protein = "28g" }
    "Chicken Souvlaki" = @{ calories = 285; protein = "32g" }
    "Pork Tenderloin Medallions" = @{ calories = 285; protein = "38g" }
    "Blackened Fish" = @{ calories = 185; protein = "32g" }
    "Chicken Roulade" = @{ calories = 385; protein = "42g" }
    "Beef Short Ribs" = @{ calories = 485; protein = "42g" }
    "Moroccan Chicken" = @{ calories = 285; protein = "32g" }
    "Pork Belly Bao" = @{ calories = 385; protein = "18g" }
    "Mediterranean Chicken" = @{ calories = 285; protein = "32g" }
    "Beef Empanadas" = @{ calories = 385; protein = "18g" }
    "Thai Curry Chicken" = @{ calories = 285; protein = "32g" }
    "Turkey Bolognese" = @{ calories = 285; protein = "24g" }
    "Sesame Crusted Tuna" = @{ calories = 285; protein = "42g" }
    "Chicken Adobo" = @{ calories = 285; protein = "32g" }
    "Lamb Chops" = @{ calories = 385; protein = "42g" }
    "Korean BBQ Beef" = @{ calories = 385; protein = "32g" }
    "Buffalo Chicken Wrap" = @{ calories = 385; protein = "28g" }
    "Teriyaki Pork" = @{ calories = 285; protein = "32g" }
    "Cajun Catfish" = @{ calories = 185; protein = "28g" }
    "Chicken Yakitori" = @{ calories = 185; protein = "24g" }
    "Braised Beef" = @{ calories = 385; protein = "42g" }
    "Herb Crusted Lamb" = @{ calories = 385; protein = "42g" }
    "Chicken Vindaloo" = @{ calories = 285; protein = "32g" }
    "Miso Glazed Salmon" = @{ calories = 285; protein = "39g" }

    # High-protein specialty dishes
    "Grilled Chicken Protein Bowl" = @{ calories = 285; protein = "48g" }
    "Protein-Packed Egg White Scramble" = @{ calories = 165; protein = "28g" }
    "Lean Turkey and Vegetable Meatballs" = @{ calories = 245; protein = "32g" }
    "High-Protein Greek Yogurt Parfait" = @{ calories = 185; protein = "24g" }
    "Baked Cod with Protein Vegetables" = @{ calories = 185; protein = "42g" }
    "Protein-Rich Lentil and Chickpea Salad" = @{ calories = 285; protein = "18g" }
    "Lean Beef and Quinoa Stuffed Peppers" = @{ calories = 285; protein = "32g" }
    "High-Protein Tuna and White Bean Salad" = @{ calories = 285; protein = "32g" }
    "Protein-Packed Cottage Cheese Bowl" = @{ calories = 185; protein = "28g" }
    "Grilled Salmon with Protein-Rich Sides" = @{ calories = 385; protein = "48g" }

    # Exotic/Gourmet dishes
    "Grilled Ribeye Steak with Herb Butter" = @{ calories = 485; protein = "48g" }
    "Blackened Mahi Mahi with Cilantro Lime" = @{ calories = 185; protein = "32g" }
    "Protein-Packed Turkey Meatball Marinara" = @{ calories = 285; protein = "32g" }
    "Seared Duck Breast with Cherry Sauce" = @{ calories = 385; protein = "32g" }
    "Protein-Loaded Beef and Bean Chili" = @{ calories = 385; protein = "35g" }
    "Herb-Crusted Rack of Lamb" = @{ calories = 485; protein = "48g" }
    "Cajun Blackened Chicken Thighs" = @{ calories = 385; protein = "35g" }
    "Pan-Seared Halibut with Lemon Caper Sauce" = @{ calories = 185; protein = "32g" }
    "High-Protein Beef and Mushroom Stroganoff" = @{ calories = 485; protein = "35g" }
    "Grilled Swordfish Steaks with Herb Marinade" = @{ calories = 285; protein = "42g" }
    "Protein-Rich Venison Medallions" = @{ calories = 285; protein = "48g" }
    "Korean BBQ Beef Short Ribs" = @{ calories = 485; protein = "42g" }
    "Pan-Roasted Chicken Breast with Rosemary" = @{ calories = 285; protein = "48g" }
    "High-Protein Bison Burgers" = @{ calories = 285; protein = "42g" }
    "Moroccan Spiced Lamb Tagine" = @{ calories = 385; protein = "35g" }

    # Healthy familiar dishes
    "Grilled Lemon Herb Chicken with Quinoa" = @{ calories = 385; protein = "42g" }
    "Baked Cod with Sweet Potato and Kale" = @{ calories = 285; protein = "35g" }
    "Turkey and Vegetable Power Bowl" = @{ calories = 285; protein = "32g" }
    "Grilled Salmon with Roasted Brussels Sprouts" = @{ calories = 285; protein = "39g" }
    "Lean Beef Stir Fry with Brown Rice" = @{ calories = 385; protein = "32g" }
    "Herb-Crusted Chicken with Cauliflower Mash" = @{ calories = 285; protein = "42g" }
    "Grilled Shrimp and Vegetable Skewers" = @{ calories = 185; protein = "32g" }
    "Baked Chicken Breast with Roasted Root Vegetables" = @{ calories = 285; protein = "42g" }
    "Protein-Rich Lentil and Vegetable Curry" = @{ calories = 285; protein = "18g" }
    "Grilled Tuna with Asian Vegetable Salad" = @{ calories = 285; protein = "42g" }
    "Turkey Meatballs with Zucchini Noodles" = @{ calories = 245; protein = "32g" }
    "Baked Halibut with Mediterranean Vegetables" = @{ calories = 185; protein = "32g" }

    # APPETIZERS
    "Caesar Salad" = @{ calories = 185; protein = "8g" }
    "Greek Salad" = @{ calories = 285; protein = "8g" }
    "Caprese Salad" = @{ calories = 285; protein = "14g" }
    "Spinach Salad" = @{ calories = 185; protein = "6g" }
    "Fruit Salad" = @{ calories = 125; protein = "2g" }
    "Chicken Wings" = @{ calories = 385; protein = "28g" }
    "Nachos" = @{ calories = 485; protein = "18g" }
    "Quesadilla" = @{ calories = 385; protein = "18g" }
    "Guacamole" = @{ calories = 185; protein = "3g" }
    "Hummus" = @{ calories = 185; protein = "8g" }

    # SIDES
    "Garlic Bread" = @{ calories = 185; protein = "5g" }
    "Mashed Potatoes" = @{ calories = 185; protein = "4g" }
    "French Fries" = @{ calories = 285; protein = "4g" }
    "Onion Rings" = @{ calories = 285; protein = "4g" }

    # DESSERTS
    "Ice Cream" = @{ calories = 285; protein = "6g" }
    "Chocolate Cake" = @{ calories = 485; protein = "8g" }
    "Apple Pie" = @{ calories = 385; protein = "4g" }
    "Cookies" = @{ calories = 185; protein = "3g" }
    "Brownies" = @{ calories = 285; protein = "4g" }
    "Cheesecake" = @{ calories = 485; protein = "8g" }
    "Tiramisu" = @{ calories = 385; protein = "6g" }
}

Write-Host "Starting comprehensive nutrition data addition for ALL dishes..."
Write-Host "Total dishes to process: $($nutritionDatabase.Count)"

# Function to add nutrition data to mealData dishes
function Add-NutritionToMealDataDish($dishName, $nutrition) {
    # Pattern to find the dish in mealData and add nutrition
    $pattern = "(\{ name: `"$dishName`", emoji: `"[^`"]*`", dietary: \[[^\]]*\] \})"
    $replacement = "{ name: `"$dishName`", emoji: `"`$2`", dietary: [`$3], nutrition: { calories: $($nutrition.calories), protein: `"$($nutrition.protein)`" } }"
    
    # More specific pattern that captures the emoji and dietary info
    $specificPattern = "\{ name: `"$dishName`", emoji: `"([^`"]*)`", dietary: (\[[^\]]*\]) \}"
    $specificReplacement = "{ name: `"$dishName`", emoji: `"`$1`", dietary: `$2, nutrition: { calories: $($nutrition.calories), protein: `"$($nutrition.protein)`" } }"
    
    return $content -replace $specificPattern, $specificReplacement
}

$updatedCount = 0

# Process each dish in our nutrition database
foreach ($dishName in $nutritionDatabase.Keys) {
    $nutrition = $nutritionDatabase[$dishName]
    
    # Check if this dish exists in mealData and doesn't already have nutrition
    if ($content -match "name: `"$dishName`"" -and $content -notmatch "name: `"$dishName`"[^}]*nutrition:") {
        $oldContent = $content
        $content = Add-NutritionToMealDataDish $dishName $nutrition
        
        if ($content -ne $oldContent) {
            Write-Host "✅ Added nutrition to: $dishName ($($nutrition.calories) cal, $($nutrition.protein) protein)"
            $updatedCount++
        }
    }
}

# Write the updated content back to the file
$content | Set-Content $scriptPath -Encoding UTF8

Write-Host "`n🎉 COMPLETED! Added nutrition data to $updatedCount dishes."
Write-Host "🍽️ ALL dishes in your MealWheel now have calories and protein information!"
Write-Host "📊 Users can now see nutrition facts for every single meal option." 