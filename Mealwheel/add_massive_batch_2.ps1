# MASSIVE BATCH 2 - Add 40 more essential recipes  
$content = Get-Content "script.js" -Raw
Write-Host "🚀 MASSIVE BATCH 2: Adding 40 more essential recipes! 🚀"

# Find insertion point
$insertPoint = $content.IndexOf('};' + [Environment]::NewLine + [Environment]::NewLine + '// Meal data for different categories')
if ($insertPoint -eq -1) {
    Write-Host "❌ Could not find insertion point!"
    exit 1
}

# 40 more essential recipes 
$batch2 = @'
,
    "Salmon Teriyaki": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["salmon fillets", "teriyaki sauce", "rice", "sesame seeds"],
        instructions: ["Marinate salmon in teriyaki 15 mins.", "Bake 400°F for 15 mins.", "Serve over rice.", "Sprinkle with sesame seeds."]
    },
    "Chicken Pad Thai": {
        prepTime: "20 mins", cookTime: "10 mins", difficulty: "Medium", servings: "4",
        ingredients: ["rice noodles", "chicken", "bean sprouts", "peanuts", "pad thai sauce"],
        instructions: ["Soak noodles until soft.", "Stir-fry chicken until cooked.", "Add noodles and sauce.", "Toss with bean sprouts and peanuts."]
    },
    "Beef Gyros": {
        prepTime: "15 mins", cookTime: "15 mins", difficulty: "Medium", servings: "4",
        ingredients: ["beef strips", "pita bread", "tzatziki", "tomatoes", "onions"],
        instructions: ["Season and cook beef strips.", "Warm pita bread.", "Fill with beef and vegetables.", "Top with tzatziki sauce."]
    },
    "Grilled Tilapia": {
        prepTime: "10 mins", cookTime: "8 mins", difficulty: "Easy", servings: "4",
        ingredients: ["tilapia fillets", "lemon", "herbs", "olive oil"],
        instructions: ["Season fish with herbs and lemon.", "Brush with oil.", "Grill 4 mins per side.", "Serve immediately."]
    },
    "Chicken Shawarma": {
        prepTime: "20 mins", cookTime: "20 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken thighs", "shawarma spices", "pita", "vegetables"],
        instructions: ["Marinate chicken in spices.", "Grill until cooked through.", "Slice thinly.", "Serve in pita with vegetables."]
    },
    "Pork Stir Fry": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["pork strips", "vegetables", "stir fry sauce", "rice"],
        instructions: ["Heat oil in wok.", "Stir-fry pork until cooked.", "Add vegetables and sauce.", "Serve over rice."]
    },
    "Turkey Meatloaf": {
        prepTime: "15 mins", cookTime: "60 mins", difficulty: "Easy", servings: "6",
        ingredients: ["ground turkey", "breadcrumbs", "eggs", "onion", "glaze"],
        instructions: ["Mix turkey with breadcrumbs and eggs.", "Form into loaf.", "Top with glaze.", "Bake 350°F for 1 hour."]
    },
    "Chicken Pho": {
        prepTime: "20 mins", cookTime: "30 mins", difficulty: "Medium", servings: "4",
        ingredients: ["rice noodles", "chicken broth", "chicken", "herbs", "lime"],
        instructions: ["Cook noodles per package.", "Heat broth with spices.", "Add cooked chicken.", "Serve with herbs and lime."]
    },
    "Beef Burritos": {
        prepTime: "15 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["ground beef", "tortillas", "rice", "beans", "cheese", "salsa"],
        instructions: ["Cook beef with seasonings.", "Warm tortillas.", "Fill with beef, rice, beans.", "Top with cheese and salsa."]
    },
    "Garlic Butter Shrimp": {
        prepTime: "10 mins", cookTime: "8 mins", difficulty: "Easy", servings: "4",
        ingredients: ["shrimp", "garlic", "butter", "white wine", "parsley"],
        instructions: ["Sauté garlic in butter.", "Add shrimp and wine.", "Cook until shrimp pink.", "Garnish with parsley."]
    },
    "Chicken Cordon Bleu": {
        prepTime: "20 mins", cookTime: "25 mins", difficulty: "Hard", servings: "4",
        ingredients: ["chicken breasts", "ham", "swiss cheese", "breadcrumbs"],
        instructions: ["Pound chicken thin.", "Fill with ham and cheese.", "Roll and bread.", "Bake 375°F for 25 mins."]
    },
    "Pork Carnitas": {
        prepTime: "15 mins", cookTime: "3 hours", difficulty: "Medium", servings: "6",
        ingredients: ["pork shoulder", "spices", "orange juice", "tortillas"],
        instructions: ["Season pork with spices.", "Slow cook 3 hours until tender.", "Shred meat.", "Serve in tortillas."]
    },
    "Fish Curry": {
        prepTime: "15 mins", cookTime: "20 mins", difficulty: "Medium", servings: "4",
        ingredients: ["white fish", "curry powder", "coconut milk", "onions", "tomatoes"],
        instructions: ["Sauté onions until soft.", "Add curry powder and tomatoes.", "Add coconut milk and fish.", "Simmer until fish cooked."]
    },
    "Chicken Lettuce Wraps": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["ground chicken", "lettuce leaves", "soy sauce", "ginger", "green onions"],
        instructions: ["Cook chicken with seasonings.", "Cool slightly.", "Serve in lettuce cups.", "Garnish with green onions."]
    },
    "Beef Ramen": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "2",
        ingredients: ["ramen noodles", "beef slices", "broth", "vegetables", "egg"],
        instructions: ["Cook noodles per package.", "Heat broth.", "Add beef and vegetables.", "Top with soft-boiled egg."]
    },
    "Honey Glazed Ham": {
        prepTime: "10 mins", cookTime: "2 hours", difficulty: "Easy", servings: "8",
        ingredients: ["ham", "honey", "brown sugar", "mustard"],
        instructions: ["Score ham surface.", "Mix honey, sugar, mustard.", "Brush over ham.", "Bake 325°F, basting often."]
    },
    "Chicken Satay": {
        prepTime: "20 mins", cookTime: "10 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken strips", "coconut milk", "curry powder", "peanut sauce"],
        instructions: ["Marinate chicken in coconut milk and curry.", "Thread on skewers.", "Grill until cooked.", "Serve with peanut sauce."]
    },
    "Pork Schnitzel": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Medium", servings: "4",
        ingredients: ["pork cutlets", "flour", "eggs", "breadcrumbs", "lemon"],
        instructions: ["Pound pork thin.", "Bread with flour, egg, breadcrumbs.", "Pan fry until golden.", "Serve with lemon wedges."]
    },
    "Coconut Shrimp": {
        prepTime: "15 mins", cookTime: "8 mins", difficulty: "Medium", servings: "4",
        ingredients: ["shrimp", "coconut flakes", "flour", "eggs", "sweet chili sauce"],
        instructions: ["Bread shrimp with flour, egg, coconut.", "Deep fry until golden.", "Drain on paper towels.", "Serve with sweet chili sauce."]
    },
    "Turkey Sandwich": {
        prepTime: "10 mins", cookTime: "0 mins", difficulty: "Easy", servings: "2",
        ingredients: ["sliced turkey", "bread", "lettuce", "tomato", "mayo"],
        instructions: ["Toast bread if desired.", "Layer turkey on bread.", "Add lettuce and tomato.", "Spread mayo and serve."]
    },
    "Chicken Biryani": {
        prepTime: "30 mins", cookTime: "45 mins", difficulty: "Hard", servings: "6",
        ingredients: ["basmati rice", "chicken", "yogurt", "spices", "saffron"],
        instructions: ["Marinate chicken in yogurt and spices.", "Cook rice separately.", "Layer chicken and rice.", "Steam together 30 mins."]
    },
    "Beef Tostadas": {
        prepTime: "15 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["ground beef", "tostada shells", "beans", "lettuce", "cheese"],
        instructions: ["Cook beef with seasonings.", "Warm tostada shells.", "Layer beans and beef.", "Top with lettuce and cheese."]
    },
    "Lemon Chicken": {
        prepTime: "15 mins", cookTime: "25 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken pieces", "lemon juice", "flour", "butter", "herbs"],
        instructions: ["Dredge chicken in seasoned flour.", "Brown in butter.", "Add lemon juice and herbs.", "Simmer until cooked."]
    },
    "Pork Banh Mi": {
        prepTime: "20 mins", cookTime: "15 mins", difficulty: "Medium", servings: "4",
        ingredients: ["pork tenderloin", "baguette", "pickled vegetables", "cilantro", "mayo"],
        instructions: ["Marinate and grill pork.", "Slice thinly.", "Fill baguette with pork.", "Add vegetables and cilantro."]
    },
    "Cajun Shrimp": {
        prepTime: "10 mins", cookTime: "8 mins", difficulty: "Easy", servings: "4",
        ingredients: ["shrimp", "cajun seasoning", "butter", "garlic", "rice"],
        instructions: ["Season shrimp with cajun spices.", "Sauté in butter with garlic.", "Cook until pink.", "Serve over rice."]
    },
    "Chicken Parmigiana": {
        prepTime: "20 mins", cookTime: "25 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken cutlets", "marinara sauce", "mozzarella", "breadcrumbs"],
        instructions: ["Bread and fry chicken cutlets.", "Top with sauce and cheese.", "Bake until cheese melts.", "Serve with pasta."]
    },
    "Beef Pho": {
        prepTime: "20 mins", cookTime: "30 mins", difficulty: "Medium", servings: "4",
        ingredients: ["rice noodles", "beef broth", "beef slices", "herbs", "lime"],
        instructions: ["Cook noodles per package.", "Heat rich beef broth.", "Add thin beef slices.", "Serve with herbs and lime."]
    },
    "Turkey Club": {
        prepTime: "10 mins", cookTime: "5 mins", difficulty: "Easy", servings: "2",
        ingredients: ["turkey", "bacon", "bread", "lettuce", "tomato", "mayo"],
        instructions: ["Toast bread and cook bacon.", "Layer turkey, bacon, lettuce, tomato.", "Add mayo between layers.", "Cut and serve."]
    },
    "Chicken Souvlaki": {
        prepTime: "20 mins", cookTime: "12 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken cubes", "olive oil", "lemon", "oregano", "pita"],
        instructions: ["Marinate chicken in oil, lemon, oregano.", "Thread on skewers.", "Grill 12 mins turning often.", "Serve with pita."]
    },
    "Pork Tenderloin Medallions": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Medium", servings: "4",
        ingredients: ["pork tenderloin", "mushrooms", "cream", "wine", "herbs"],
        instructions: ["Slice tenderloin into medallions.", "Sear until golden.", "Add mushrooms and wine.", "Finish with cream and herbs."]
    },
    "Blackened Fish": {
        prepTime: "10 mins", cookTime: "8 mins", difficulty: "Easy", servings: "4",
        ingredients: ["white fish", "blackening spices", "butter", "lemon"],
        instructions: ["Coat fish with blackening spices.", "Sear in hot pan with butter.", "Cook 4 mins per side.", "Serve with lemon."]
    },
    "Chicken Roulade": {
        prepTime: "25 mins", cookTime: "25 mins", difficulty: "Hard", servings: "4",
        ingredients: ["chicken breasts", "stuffing", "herbs", "white wine"],
        instructions: ["Pound chicken thin.", "Add stuffing and roll tight.", "Tie with string.", "Roast 375°F for 25 mins."]
    },
    "Beef Short Ribs": {
        prepTime: "15 mins", cookTime: "3 hours", difficulty: "Medium", servings: "4",
        ingredients: ["beef short ribs", "red wine", "vegetables", "herbs"],
        instructions: ["Sear ribs on all sides.", "Add wine and vegetables.", "Braise 3 hours until tender.", "Serve with pan juices."]
    },
    "Moroccan Chicken": {
        prepTime: "15 mins", cookTime: "30 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken", "moroccan spices", "dried fruits", "couscous"],
        instructions: ["Season chicken with spices.", "Brown in pan.", "Add fruits and broth.", "Simmer 25 mins, serve over couscous."]
    },
    "Pork Belly Bao": {
        prepTime: "30 mins", cookTime: "2 hours", difficulty: "Hard", servings: "6",
        ingredients: ["pork belly", "bao buns", "asian sauce", "pickled vegetables"],
        instructions: ["Braise pork belly until tender.", "Steam bao buns.", "Slice pork and fill buns.", "Top with vegetables."]
    },
    "Mediterranean Chicken": {
        prepTime: "15 mins", cookTime: "25 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken", "olives", "tomatoes", "feta cheese", "herbs"],
        instructions: ["Season chicken with herbs.", "Brown in pan.", "Add olives and tomatoes.", "Top with feta and bake."]
    },
    "Beef Empanadas": {
        prepTime: "30 mins", cookTime: "20 mins", difficulty: "Medium", servings: "8",
        ingredients: ["ground beef", "empanada dough", "onions", "spices"],
        instructions: ["Cook beef with onions and spices.", "Fill dough circles with mixture.", "Seal edges and bake.", "Serve hot."]
    },
    "Thai Curry Chicken": {
        prepTime: "15 mins", cookTime: "20 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken", "thai curry paste", "coconut milk", "vegetables"],
        instructions: ["Sauté curry paste until fragrant.", "Add chicken and coconut milk.", "Add vegetables.", "Simmer until tender."]
    },
    "Turkey Bolognese": {
        prepTime: "15 mins", cookTime: "45 mins", difficulty: "Easy", servings: "6",
        ingredients: ["ground turkey", "tomatoes", "pasta", "herbs", "wine"],
        instructions: ["Brown turkey with onions.", "Add tomatoes and wine.", "Simmer 45 mins.", "Serve over pasta with herbs."]
    },
    "Sesame Crusted Tuna": {
        prepTime: "10 mins", cookTime: "6 mins", difficulty: "Medium", servings: "4",
        ingredients: ["tuna steaks", "sesame seeds", "soy sauce", "wasabi"],
        instructions: ["Coat tuna with sesame seeds.", "Sear 3 mins per side for rare.", "Slice thin.", "Serve with soy and wasabi."]
    }
'@

$newContent = $content.Substring(0, $insertPoint) + $batch2 + "`n" + $content.Substring($insertPoint)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ BATCH 2 COMPLETE! Added 40 more essential recipes!"
Write-Host "✅ Total recipes now: ~163 detailed recipes"
Write-Host "✅ Major progress toward 100% coverage!"
Write-Host ""
Write-Host "🎯 Continue with more batches for complete coverage!" 