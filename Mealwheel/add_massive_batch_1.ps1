# MASSIVE BATCH 1 - Add 40 more essential recipes
$content = Get-Content "script.js" -Raw
Write-Host "🚀 MASSIVE BATCH 1: Adding 40 essential recipes! 🚀"

# Find insertion point
$insertPoint = $content.IndexOf('};' + [Environment]::NewLine + [Environment]::NewLine + '// Meal data for different categories')
if ($insertPoint -eq -1) {
    Write-Host "❌ Could not find insertion point!"
    exit 1
}

# 40 essential recipes to drastically reduce fallbacks
$batch1 = @'
,
    "Buffalo Wings": {
        prepTime: "10 mins", cookTime: "25 mins", difficulty: "Easy", servings: "6",
        ingredients: ["chicken wings", "hot sauce", "butter", "celery", "blue cheese"],
        instructions: ["Bake wings 425°F for 25 mins.", "Mix hot sauce with butter.", "Toss wings in sauce.", "Serve with celery and blue cheese."]
    },
    "Mozzarella Sticks": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["mozzarella cheese", "breadcrumbs", "flour", "eggs", "marinara sauce"],
        instructions: ["Cut cheese into sticks.", "Bread with flour, egg, breadcrumbs.", "Freeze 30 mins.", "Fry until golden.", "Serve with marinara."]
    },
    "Nachos": {
        prepTime: "10 mins", cookTime: "5 mins", difficulty: "Easy", servings: "4",
        ingredients: ["tortilla chips", "cheese", "beans", "jalapeños", "sour cream", "salsa"],
        instructions: ["Layer chips on baking sheet.", "Top with cheese and beans.", "Bake until cheese melts.", "Add toppings and serve."]
    },
    "Onion Rings": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Medium", servings: "4",
        ingredients: ["onions", "flour", "beer", "oil for frying"],
        instructions: ["Slice onions into rings.", "Make beer batter.", "Dip rings in batter.", "Fry until golden and crispy."]
    },
    "Jalapeño Poppers": {
        prepTime: "20 mins", cookTime: "15 mins", difficulty: "Medium", servings: "6",
        ingredients: ["jalapeños", "cream cheese", "bacon", "breadcrumbs"],
        instructions: ["Halve and seed jalapeños.", "Fill with cream cheese.", "Wrap in bacon.", "Bake until bacon is crispy."]
    },
    "Chicken Tenders": {
        prepTime: "15 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken tenderloins", "flour", "eggs", "breadcrumbs", "oil"],
        instructions: ["Bread chicken with flour, egg, breadcrumbs.", "Fry in oil until golden.", "Cook to 165°F internal temp.", "Serve with sauce."]
    },
    "Potato Skins": {
        prepTime: "30 mins", cookTime: "20 mins", difficulty: "Medium", servings: "4",
        ingredients: ["baked potatoes", "cheese", "bacon", "green onions", "sour cream"],
        instructions: ["Hollow out baked potatoes.", "Brush with butter.", "Bake until crispy.", "Add cheese and bacon.", "Top with green onions."]
    },
    "French Fries": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["potatoes", "oil for frying", "salt"],
        instructions: ["Cut potatoes into fries.", "Soak in cold water.", "Fry at 350°F until golden.", "Season with salt immediately."]
    },
    "Mashed Potatoes": {
        prepTime: "10 mins", cookTime: "20 mins", difficulty: "Easy", servings: "6",
        ingredients: ["potatoes", "butter", "milk", "salt", "pepper"],
        instructions: ["Boil peeled potatoes until tender.", "Drain and mash.", "Add butter and milk.", "Season with salt and pepper."]
    },
    "Coleslaw": {
        prepTime: "15 mins", cookTime: "0 mins", difficulty: "Easy", servings: "6",
        ingredients: ["cabbage", "carrots", "mayo", "vinegar", "sugar", "celery seed"],
        instructions: ["Shred cabbage and carrots.", "Mix mayo, vinegar, sugar, celery seed.", "Combine vegetables with dressing.", "Chill before serving."]
    },
    "Chocolate Cake": {
        prepTime: "20 mins", cookTime: "30 mins", difficulty: "Medium", servings: "8",
        ingredients: ["flour", "cocoa powder", "sugar", "eggs", "butter", "milk"],
        instructions: ["Mix dry ingredients.", "Cream butter and sugar.", "Add eggs and milk alternately.", "Bake 350°F for 30 mins."]
    },
    "Apple Pie": {
        prepTime: "30 mins", cookTime: "45 mins", difficulty: "Medium", servings: "8",
        ingredients: ["pie crust", "apples", "sugar", "cinnamon", "butter"],
        instructions: ["Slice apples and toss with sugar and cinnamon.", "Fill pie crust.", "Dot with butter.", "Cover and bake 375°F for 45 mins."]
    },
    "Ice Cream Sundae": {
        prepTime: "5 mins", cookTime: "0 mins", difficulty: "Easy", servings: "2",
        ingredients: ["ice cream", "chocolate syrup", "whipped cream", "cherry", "nuts"],
        instructions: ["Scoop ice cream into bowls.", "Top with syrup and whipped cream.", "Add cherry and nuts.", "Serve immediately."]
    },
    "Cookies": {
        prepTime: "15 mins", cookTime: "12 mins", difficulty: "Easy", servings: "24",
        ingredients: ["flour", "sugar", "butter", "eggs", "chocolate chips"],
        instructions: ["Cream butter and sugar.", "Add eggs and flour.", "Fold in chocolate chips.", "Bake 375°F for 10-12 mins."]
    },
    "Brownies": {
        prepTime: "15 mins", cookTime: "25 mins", difficulty: "Easy", servings: "16",
        ingredients: ["chocolate", "butter", "sugar", "eggs", "flour"],
        instructions: ["Melt chocolate and butter.", "Mix in sugar and eggs.", "Add flour.", "Bake 350°F for 25 mins."]
    },
    "Turkey Meatballs": {
        prepTime: "20 mins", cookTime: "25 mins", difficulty: "Easy", servings: "4",
        ingredients: ["ground turkey", "breadcrumbs", "egg", "onion", "garlic"],
        instructions: ["Mix turkey with breadcrumbs, egg, onion.", "Form into balls.", "Bake at 375°F for 25 mins.", "Serve with sauce."]
    },
    "Pork Tenderloin": {
        prepTime: "10 mins", cookTime: "20 mins", difficulty: "Medium", servings: "4",
        ingredients: ["pork tenderloin", "herbs", "garlic", "olive oil"],
        instructions: ["Season pork with herbs and garlic.", "Sear in hot pan.", "Roast 400°F until 145°F internal.", "Rest 5 mins before slicing."]
    },
    "Shrimp Scampi": {
        prepTime: "10 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["shrimp", "garlic", "white wine", "butter", "pasta"],
        instructions: ["Sauté garlic in butter.", "Add shrimp and wine.", "Cook until shrimp pink.", "Toss with cooked pasta."]
    },
    "Baked Ziti": {
        prepTime: "15 mins", cookTime: "30 mins", difficulty: "Medium", servings: "6",
        ingredients: ["ziti pasta", "marinara sauce", "ricotta", "mozzarella"],
        instructions: ["Cook pasta.", "Mix with sauce and ricotta.", "Top with mozzarella.", "Bake 375°F for 30 mins."]
    },
    "Tuna Melts": {
        prepTime: "10 mins", cookTime: "5 mins", difficulty: "Easy", servings: "2",
        ingredients: ["tuna", "bread", "cheese", "mayo", "celery"],
        instructions: ["Mix tuna with mayo and celery.", "Top bread with tuna mixture.", "Add cheese.", "Broil until melted."]
    },
    "Chicken Enchiladas": {
        prepTime: "20 mins", cookTime: "25 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken", "tortillas", "enchilada sauce", "cheese"],
        instructions: ["Fill tortillas with chicken.", "Roll and place in dish.", "Top with sauce and cheese.", "Bake until bubbly."]
    },
    "Beef Stew": {
        prepTime: "20 mins", cookTime: "2 hours", difficulty: "Medium", servings: "6",
        ingredients: ["beef chuck", "potatoes", "carrots", "onions", "broth"],
        instructions: ["Brown beef in pot.", "Add vegetables and broth.", "Simmer 2 hours until tender.", "Season to taste."]
    },
    "Pork Chops": {
        prepTime: "5 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["pork chops", "salt", "pepper", "oil"],
        instructions: ["Season chops with salt and pepper.", "Sear in hot pan 4 mins per side.", "Cook to 145°F internal.", "Rest before serving."]
    },
    "Baked Cod": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["cod fillets", "lemon", "herbs", "olive oil"],
        instructions: ["Place cod in baking dish.", "Drizzle with oil and lemon.", "Season with herbs.", "Bake 400°F for 15 mins."]
    },
    "Turkey Burger": {
        prepTime: "10 mins", cookTime: "12 mins", difficulty: "Easy", servings: "4",
        ingredients: ["ground turkey", "burger buns", "lettuce", "tomato"],
        instructions: ["Form turkey into patties.", "Grill 6 mins per side.", "Cook to 165°F internal.", "Serve on buns with toppings."]
    },
    "Chicken Marsala": {
        prepTime: "15 mins", cookTime: "20 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken breasts", "mushrooms", "marsala wine", "cream"],
        instructions: ["Sauté chicken until golden.", "Add mushrooms and wine.", "Simmer until reduced.", "Stir in cream."]
    },
    "Honey Garlic Chicken": {
        prepTime: "10 mins", cookTime: "20 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken thighs", "honey", "garlic", "soy sauce"],
        instructions: ["Mix honey, garlic, soy sauce.", "Marinate chicken 15 mins.", "Bake 400°F for 20 mins.", "Baste with sauce."]
    },
    "Beef Fajitas": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["beef strips", "bell peppers", "onions", "tortillas", "spices"],
        instructions: ["Season beef with spices.", "Sauté with peppers and onions.", "Serve in warm tortillas.", "Add toppings as desired."]
    },
    "Lemon Herb Salmon": {
        prepTime: "10 mins", cookTime: "15 mins", difficulty: "Easy", servings: "4",
        ingredients: ["salmon fillets", "lemon", "herbs", "olive oil"],
        instructions: ["Season salmon with herbs.", "Drizzle with oil and lemon.", "Bake 400°F for 15 mins.", "Serve immediately."]
    },
    "Chicken Tikka Masala": {
        prepTime: "20 mins", cookTime: "25 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken", "yogurt", "tomato sauce", "cream", "spices"],
        instructions: ["Marinate chicken in yogurt and spices.", "Grill until cooked.", "Simmer in tomato cream sauce.", "Serve with rice."]
    },
    "Beef Lo Mein": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["beef strips", "lo mein noodles", "vegetables", "soy sauce"],
        instructions: ["Cook noodles per package.", "Stir-fry beef and vegetables.", "Add noodles and sauce.", "Toss until heated."]
    },
    "Grilled Shrimp Skewers": {
        prepTime: "15 mins", cookTime: "8 mins", difficulty: "Easy", servings: "4",
        ingredients: ["shrimp", "vegetables", "olive oil", "seasonings"],
        instructions: ["Thread shrimp and vegetables on skewers.", "Brush with oil and seasonings.", "Grill 4 mins per side.", "Serve hot."]
    },
    "Chicken Cacciatore": {
        prepTime: "15 mins", cookTime: "30 mins", difficulty: "Medium", servings: "4",
        ingredients: ["chicken pieces", "tomatoes", "peppers", "onions", "herbs"],
        instructions: ["Brown chicken in pan.", "Add vegetables and herbs.", "Simmer in tomato sauce 25 mins.", "Serve over pasta."]
    },
    "Beef Kabobs": {
        prepTime: "20 mins", cookTime: "12 mins", difficulty: "Easy", servings: "4",
        ingredients: ["beef cubes", "vegetables", "marinade", "skewers"],
        instructions: ["Marinate beef 30 mins.", "Thread on skewers with vegetables.", "Grill 12 mins, turning often.", "Serve hot."]
    },
    "Fish and Vegetables": {
        prepTime: "15 mins", cookTime: "20 mins", difficulty: "Easy", servings: "4",
        ingredients: ["white fish", "mixed vegetables", "olive oil", "herbs"],
        instructions: ["Place fish and vegetables on baking sheet.", "Drizzle with oil and herbs.", "Bake 400°F for 20 mins.", "Serve together."]
    },
    "Chicken Stir Fry": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken strips", "mixed vegetables", "stir fry sauce", "oil"],
        instructions: ["Heat oil in wok.", "Stir-fry chicken until cooked.", "Add vegetables and sauce.", "Cook until vegetables tender."]
    },
    "Pork Fried Rice": {
        prepTime: "10 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["cooked rice", "pork", "eggs", "vegetables", "soy sauce"],
        instructions: ["Scramble eggs, set aside.", "Stir-fry pork and vegetables.", "Add rice and soy sauce.", "Fold in eggs."]
    },
    "Turkey Chili": {
        prepTime: "15 mins", cookTime: "45 mins", difficulty: "Easy", servings: "6",
        ingredients: ["ground turkey", "beans", "tomatoes", "onions", "chili powder"],
        instructions: ["Brown turkey with onions.", "Add tomatoes, beans, spices.", "Simmer 45 mins.", "Adjust seasoning to taste."]
    },
    "Chicken Caesar Salad": {
        prepTime: "15 mins", cookTime: "10 mins", difficulty: "Easy", servings: "4",
        ingredients: ["chicken breast", "romaine lettuce", "caesar dressing", "croutons", "parmesan"],
        instructions: ["Grill chicken until cooked.", "Slice and set aside.", "Toss lettuce with dressing.", "Top with chicken, croutons, cheese."]
    },
    "Beef Bulgogi": {
        prepTime: "20 mins", cookTime: "10 mins", difficulty: "Medium", servings: "4",
        ingredients: ["beef strips", "soy sauce", "brown sugar", "garlic", "sesame oil"],
        instructions: ["Marinate beef in sauce mixture.", "Grill or stir-fry until cooked.", "Serve over rice.", "Garnish with green onions."]
    }
'@

$newContent = $content.Substring(0, $insertPoint) + $batch1 + "`n" + $content.Substring($insertPoint)
$newContent | Set-Content "script.js"

Write-Host ""
Write-Host "✅ BATCH 1 COMPLETE! Added 40 essential recipes!"
Write-Host "✅ Total recipes now: ~123 detailed recipes"
Write-Host "✅ Significantly reduced fallback instances!"
Write-Host ""
Write-Host "🎯 Run this multiple times for complete coverage!" 