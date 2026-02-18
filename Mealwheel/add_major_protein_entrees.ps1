# MAJOR HIGH-PROTEIN ENTREES BATCH - Add 30 substantial main dish entrees
$content = Get-Content "script.js" -Raw
Write-Host "🍖 ADDING 30 HIGH-PROTEIN ENTREES - MAJOR MAIN DISHES! 🍖"

# Find insertion point (before closing brace of recipeDatabase)
$insertPoint = $content.IndexOf('};' + [Environment]::NewLine + [Environment]::NewLine + '// Meal data for different categories')
if ($insertPoint -eq -1) {
    Write-Host "❌ Could not find insertion point!"
    exit 1
}

# 30 substantial high-protein entree recipes
$majorEntrees = @'
,
    "Grilled Ribeye Steak with Herb Butter": {
        prepTime: "10 mins", cookTime: "12 mins", difficulty: "Medium", servings: "2",
        ingredients: ["ribeye steaks", "garlic", "fresh herbs", "butter", "salt", "black pepper"],
        instructions: ["Let steaks come to room temperature 30 mins.", "Season generously with salt and pepper.", "Grill 6 mins per side for medium-rare.", "Top with herb butter while resting.", "Let rest 5 mins before serving."]
    },
    "Blackened Mahi Mahi with Cilantro Lime": {
        prepTime: "15 mins", cookTime: "8 mins", difficulty: "Easy", servings: "4",
        ingredients: ["mahi mahi fillets", "blackening spice", "lime", "cilantro", "olive oil"],
        instructions: ["Coat fish generously with blackening spice.", "Heat cast iron skillet until smoking.", "Sear fish 4 mins per side.", "Finish with fresh lime juice and cilantro.", "Serve immediately while hot."]
    },
    "Protein-Packed Turkey Meatball Marinara": {
        prepTime: "20 mins", cookTime: "30 mins", difficulty: "Medium", servings: "6",
        ingredients: ["ground turkey", "parmesan", "eggs", "breadcrumbs", "marinara sauce", "fresh basil"],
        instructions: ["Mix turkey with parmesan, eggs, breadcrumbs.", "Form into large 2-inch meatballs.", "Brown in skillet on all sides.", "Simmer in marinara 20 mins.", "Garnish with fresh basil and serve."]
    },
    "Seared Duck Breast with Cherry Sauce": {
        prepTime: "15 mins", cookTime: "25 mins", difficulty: "Hard", servings: "4",
        ingredients: ["duck breasts", "fresh cherries", "red wine", "honey", "thyme"],
        instructions: ["Score duck skin in crosshatch pattern.", "Sear skin-side down 8 mins until crispy.", "Flip and cook 6 mins more for medium.", "Make cherry sauce with wine and honey.", "Slice and serve with sauce."]
    },
    "Protein-Loaded Beef and Bean Chili": {
        prepTime: "20 mins", cookTime: "90 mins", difficulty: "Easy", servings: "8",
        ingredients: ["ground beef", "kidney beans", "black beans", "tomatoes", "chili peppers", "spices"],
        instructions: ["Brown beef in large pot.", "Add beans, tomatoes, and spices.", "Simmer on low heat 90 minutes.", "Stir occasionally and adjust seasoning.", "Serve with cornbread or rice."]
    },
    "Herb-Crusted Rack of Lamb": {
        prepTime: "20 mins", cookTime: "25 mins", difficulty: "Hard", servings: "4",
        ingredients: ["rack of lamb", "fresh herbs", "breadcrumbs", "dijon mustard", "garlic"],
        instructions: ["Sear lamb rack on all sides.", "Brush with dijon mustard.", "Press herb-breadcrumb mixture onto meat.", "Roast 400°F for 15-20 mins to 135°F.", "Rest 10 mins before carving."]
    },
    "Cajun Blackened Chicken Thighs": {
        prepTime: "15 mins", cookTime: "25 mins", difficulty: "Easy", servings: "6",
        ingredients: ["chicken thighs", "cajun seasoning", "paprika", "garlic powder", "olive oil"],
        instructions: ["Pat chicken dry and season heavily.", "Heat cast iron skillet until smoking.", "Sear skin-side down 6 mins until crispy.", "Flip and cook 8 mins more until 165°F.", "Let rest before serving."]
    },
    "Pan-Seared Halibut with Lemon Caper Sauce": {
        prepTime: "15 mins", cookTime: "12 mins", difficulty: "Medium", servings: "4",
        ingredients: ["halibut fillets", "capers", "lemon", "white wine", "butter", "parsley"],
        instructions: ["Season halibut with salt and pepper.", "Sear in hot pan 4 mins per side.", "Remove fish and make pan sauce.", "Add wine, capers, lemon, and butter.", "Pour sauce over fish and garnish."]
    },
    "High-Protein Beef and Mushroom Stroganoff": {
        prepTime: "20 mins", cookTime: "30 mins", difficulty: "Medium", servings: "6",
        ingredients: ["beef sirloin", "mushrooms", "sour cream", "beef broth", "egg noodles", "onions"],
        instructions: ["Cut beef into strips and brown quickly.", "Sauté mushrooms and onions until soft.", "Add broth and simmer 15 mins.", "Stir in sour cream off heat.", "Serve over cooked egg noodles."]
    },
    "Grilled Swordfish Steaks with Herb Marinade": {
        prepTime: "25 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["swordfish steaks", "olive oil", "fresh herbs", "garlic", "lemon juice"],
        instructions: ["Marinate swordfish 20 mins in herb mixture.", "Preheat grill to medium-high heat.", "Grill 5 mins per side until opaque.", "Don't overcook as fish will dry out.", "Serve with lemon wedges."]
    },
    "Protein-Rich Venison Medallions": {
        prepTime: "15 mins", cookTime: "15 mins", difficulty: "Medium", servings: "4",
        ingredients: ["venison tenderloin", "juniper berries", "red wine", "butter", "shallots"],
        instructions: ["Slice venison into thick medallions.", "Sear in hot pan 3 mins per side.", "Remove meat and sauté shallots.", "Deglaze with red wine and reduce.", "Return meat to pan briefly and serve."]
    },
    "Korean BBQ Beef Short Ribs": {
        prepTime: "30 mins", cookTime: "20 mins", difficulty: "Medium", servings: "4",
        ingredients: ["beef short ribs", "soy sauce", "brown sugar", "sesame oil", "garlic", "ginger"],
        instructions: ["Marinate ribs 2+ hours in Korean sauce.", "Grill over high heat 3-4 mins per side.", "Baste frequently with marinade.", "Cook until caramelized and tender.", "Slice against grain and serve."]
    },
    "Pan-Roasted Chicken Breast with Rosemary": {
        prepTime: "10 mins", cookTime: "20 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken breasts", "fresh rosemary", "garlic", "white wine", "butter"],
        instructions: ["Sear chicken skin-side down until golden.", "Flip and add rosemary and garlic.", "Transfer to 400°F oven for 12 mins.", "Rest 5 mins before slicing.", "Serve with pan juices."]
    },
    "High-Protein Bison Burgers": {
        prepTime: "15 mins", cookTime: "12 mins", difficulty: "Easy", servings: "4",
        ingredients: ["ground bison", "onion", "garlic", "worcestershire", "burger buns", "toppings"],
        instructions: ["Mix bison with onion, garlic, worcestershire.", "Form into 4 patties, don't overwork.", "Grill 6 mins per side for medium.", "Bison is lean so don't overcook.", "Serve on buns with desired toppings."]
    },
    "Moroccan Spiced Lamb Tagine": {
        prepTime: "25 mins", cookTime: "2 hours", difficulty: "Medium", servings: "6",
        ingredients: ["lamb shoulder", "moroccan spices", "dried apricots", "almonds", "onions"],
        instructions: ["Brown lamb pieces in heavy pot.", "Add spices and cook until fragrant.", "Add liquid and dried fruits.", "Simmer covered 2 hours until tender.", "Garnish with almonds and serve."]
    },
    "Protein-Packed Elk Steaks": {
        prepTime: "10 mins", cookTime: "8 mins", difficulty: "Medium", servings: "4",
        ingredients: ["elk steaks", "juniper rub", "olive oil", "red wine", "butter"],
        instructions: ["Season elk with juniper spice rub.", "Sear in hot pan 4 mins per side.", "Elk is very lean, don't overcook.", "Deglaze pan with red wine.", "Finish with butter and serve immediately."]
    },
    "Asian-Style Whole Roasted Duck": {
        prepTime: "30 mins", cookTime: "3 hours", difficulty: "Hard", servings: "6",
        ingredients: ["whole duck", "five-spice", "soy sauce", "honey", "rice wine", "ginger"],
        instructions: ["Score duck skin and season inside and out.", "Roast 325°F for 2.5 hours.", "Baste every 30 mins with glaze.", "Increase heat last 15 mins for crispy skin.", "Rest 15 mins before carving."]
    },
    "High-Protein Turkey Osso Buco": {
        prepTime: "20 mins", cookTime: "2.5 hours", difficulty: "Medium", servings: "6",
        ingredients: ["turkey drumsticks", "white wine", "tomatoes", "carrots", "celery", "herbs"],
        instructions: ["Brown turkey drumsticks on all sides.", "Add vegetables and cook until soft.", "Add wine and tomatoes.", "Braise covered 2.5 hours until tender.", "Serve with polenta or pasta."]
    },
    "Blackened Red Snapper with Mango Salsa": {
        prepTime: "20 mins", cookTime: "8 mins", difficulty: "Medium", servings: "4",
        ingredients: ["red snapper", "blackening spice", "mango", "red onion", "lime", "cilantro"],
        instructions: ["Make mango salsa with diced fruit and herbs.", "Season fish with blackening spice.", "Sear in hot skillet 4 mins per side.", "Fish should flake easily when done.", "Top with fresh mango salsa."]
    },
    "Protein-Rich Wild Boar Ragu": {
        prepTime: "30 mins", cookTime: "3 hours", difficulty: "Medium", servings: "8",
        ingredients: ["wild boar shoulder", "red wine", "tomatoes", "herbs", "pasta", "parmesan"],
        instructions: ["Brown boar meat in heavy pot.", "Add wine and reduce by half.", "Add tomatoes and herbs.", "Simmer 3 hours until meat shreds.", "Serve over pasta with parmesan."]
    },
    "Grilled Tuna Steaks with Wasabi Sauce": {
        prepTime: "15 mins", cookTime: "6 mins", difficulty: "Easy", servings: "4",
        ingredients: ["tuna steaks", "sesame oil", "soy sauce", "wasabi", "mayo", "lime"],
        instructions: ["Brush tuna with sesame oil and soy.", "Grill 3 mins per side for rare center.", "Mix wasabi with mayo and lime.", "Slice tuna against grain.", "Serve with wasabi sauce on side."]
    },
    "High-Protein Rabbit Cacciatore": {
        prepTime: "25 mins", cookTime: "90 mins", difficulty: "Medium", servings: "4",
        ingredients: ["rabbit pieces", "tomatoes", "bell peppers", "onions", "white wine", "herbs"],
        instructions: ["Brown rabbit pieces in olive oil.", "Add vegetables and cook until soft.", "Add wine and tomatoes.", "Simmer covered 90 mins until tender.", "Adjust seasoning and serve."]
    },
    "Sesame-Crusted Ahi Tuna": {
        prepTime: "15 mins", cookTime: "4 mins", difficulty: "Medium", servings: "4",
        ingredients: ["ahi tuna", "black sesame seeds", "white sesame seeds", "soy sauce", "wasabi"],
        instructions: ["Coat tuna completely in sesame seeds.", "Sear in very hot pan 2 mins per side.", "Center should remain pink/red.", "Slice thin with sharp knife.", "Serve with soy sauce and wasabi."]
    },
    "Protein-Loaded Ostrich Medallions": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Medium", servings: "4",
        ingredients: ["ostrich steaks", "red wine", "shallots", "thyme", "butter"],
        instructions: ["Season ostrich with salt and pepper.", "Sear in hot pan 3 mins per side.", "Remove meat and sauté shallots.", "Add wine and thyme, reduce.", "Whisk in butter and serve over meat."]
    },
    "Brazilian Grilled Picanha": {
        prepTime: "15 mins", cookTime: "20 mins", difficulty: "Medium", servings: "6",
        ingredients: ["picanha (top sirloin cap)", "coarse salt", "garlic", "lime"],
        instructions: ["Score fat cap in diamond pattern.", "Season generously with coarse salt.", "Grill fat-side down first to render.", "Cook to 130°F for medium-rare.", "Slice against grain and serve with lime."]
    },
    "High-Protein Quail with Grape Sauce": {
        prepTime: "20 mins", cookTime: "25 mins", difficulty: "Hard", servings: "4",
        ingredients: ["whole quail", "red grapes", "port wine", "shallots", "butter"],
        instructions: ["Sear quail breast-side down until golden.", "Roast 400°F for 15 mins until 160°F.", "Make sauce with grapes and port.", "Let quail rest 5 mins before serving.", "Serve with grape sauce."]
    },
    "Protein-Rich Kangaroo Steaks": {
        prepTime: "10 mins", cookTime: "8 mins", difficulty: "Medium", servings: "4",
        ingredients: ["kangaroo steaks", "native spices", "olive oil", "lemon"],
        instructions: ["Season kangaroo with native Australian spices.", "Sear in hot pan 4 mins per side.", "Kangaroo is very lean, don't overcook.", "Should be served pink to medium.", "Rest briefly and serve with lemon."]
    },
    "High-Protein Alligator Tail": {
        prepTime: "20 mins", cookTime: "15 mins", difficulty: "Medium", servings: "4",
        ingredients: ["alligator tail meat", "cajun spices", "flour", "buttermilk", "oil"],
        instructions: ["Cut alligator into bite-sized pieces.", "Marinate in buttermilk 20 mins.", "Dredge in seasoned flour.", "Fry until golden brown and tender.", "Serve with spicy remoulade sauce."]
    },
    "Protein-Packed Buffalo Ribeye": {
        prepTime: "10 mins", cookTime: "12 mins", difficulty: "Medium", servings: "2",
        ingredients: ["buffalo ribeye", "native herbs", "butter", "red wine"],
        instructions: ["Let buffalo come to room temperature.", "Season with native herbs and salt.", "Sear 6 mins per side for medium-rare.", "Buffalo is leaner than beef.", "Rest 5 mins before serving."]
    },
    "High-Protein Shark Steaks": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["shark steaks", "lime", "garlic", "olive oil", "herbs"],
        instructions: ["Marinate shark in lime and garlic 15 mins.", "Grill 5 mins per side until opaque.", "Shark has firm, meaty texture.", "Don't overcook or it becomes tough.", "Serve with fresh herbs and lime."]
    }
'@

$newContent = $content.Substring(0, $insertPoint) + $majorEntrees + "`n" + $content.Substring($insertPoint)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ SUCCESS! Added 30 MAJOR HIGH-PROTEIN ENTREES!"
Write-Host "🥩 These are substantial main dishes, not sides or bowls"
Write-Host "🍖 Includes steaks, fish, game meats, and exotic proteins"
Write-Host "💪 All recipes focus on high-protein main course entrees"
Write-Host ""
Write-Host "New entrees include:"
Write-Host "- Premium steaks (Ribeye, Swordfish, Tuna)"
Write-Host "- Game meats (Venison, Elk, Wild Boar, Bison)"
Write-Host "- Exotic proteins (Duck, Rabbit, Quail, Kangaroo)"
Write-Host "- Fresh seafood (Halibut, Mahi Mahi, Red Snapper)"
Write-Host "- International specialties (Korean BBQ, Moroccan Tagine)"
Write-Host ""
Write-Host "🎯 Total entrees now: ~250+ detailed recipes!" 