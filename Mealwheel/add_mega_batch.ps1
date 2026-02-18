# Mega Batch - Add remaining high-priority recipes
$content = Get-Content "script.js" -Raw
Write-Host "Adding Mega Batch: Remaining High-Priority Recipes..."
$insertionPoint = $content.LastIndexOf('};')

$newRecipes = @'
    "Fish and Vegetables": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Fish fillets", "Mixed vegetables", "Olive oil", "Seasonings"],
        instructions: ["Season fish and vegetables.", "Bake at 400°F for 15-20 minutes.", "Serve hot."]
    },
    "Chicken Stir Fry": {
        prepTime: "15 mins",
        cookTime: "10 mins", 
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Chicken strips", "Mixed vegetables", "Stir fry sauce", "Oil", "Rice"],
        instructions: ["Heat oil in wok.", "Stir-fry chicken until cooked.", "Add vegetables and sauce.", "Serve over rice."]
    },
    "Pork Fried Rice": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy", 
        servings: "4",
        ingredients: ["Cooked rice", "Pork pieces", "Eggs", "Soy sauce", "Vegetables"],
        instructions: ["Scramble eggs, set aside.", "Cook pork and vegetables.", "Add rice and soy sauce.", "Mix in eggs."]
    },
    "Turkey Chili": {
        prepTime: "15 mins",
        cookTime: "45 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: ["Ground turkey", "Beans", "Tomatoes", "Chili spices", "Onions"],
        instructions: ["Brown turkey and onions.", "Add tomatoes, beans, spices.", "Simmer 30 minutes.", "Serve hot."]
    },
    "Chicken Caesar Salad": {
        prepTime: "15 mins",
        cookTime: "0 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Grilled chicken", "Romaine lettuce", "Caesar dressing", "Croutons", "Parmesan"],
        instructions: ["Slice grilled chicken.", "Toss lettuce with dressing.", "Top with chicken, croutons, cheese."]
    },
    "Beef Bulgogi": {
        prepTime: "20 mins",
        cookTime: "15 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: ["Beef strips", "Soy sauce", "Sugar", "Garlic", "Asian vegetables"],
        instructions: ["Marinate beef in sauce.", "Stir-fry until caramelized.", "Serve with vegetables and rice."]
    },
    "Salmon Teriyaki": {
        prepTime: "5 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Salmon fillets", "Teriyaki sauce", "Oil", "Green onions"],
        instructions: ["Season salmon with salt and pepper.", "Cook in oil 4 minutes per side.", "Brush with teriyaki sauce.", "Garnish with green onions."]
    },
    "Chicken Pad Thai": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: ["Rice noodles", "Chicken", "Pad Thai sauce", "Bean sprouts", "Peanuts"],
        instructions: ["Cook noodles according to package.", "Stir-fry chicken until done.", "Add noodles and sauce.", "Top with sprouts and peanuts."]
    },
    "Beef Gyros": {
        prepTime: "15 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Beef strips", "Pita bread", "Tzatziki sauce", "Tomatoes", "Onions"],
        instructions: ["Cook seasoned beef strips.", "Warm pita bread.", "Fill with beef and vegetables.", "Top with tzatziki sauce."]
    },
    "Veggie Burger": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Veggie patties", "Burger buns", "Lettuce", "Tomato", "Condiments"],
        instructions: ["Cook veggie patties according to package.", "Toast buns if desired.", "Assemble with vegetables and condiments."]
    },
    "Vegetable Stir Fry": {
        prepTime: "10 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Mixed vegetables", "Stir fry sauce", "Oil", "Garlic", "Rice"],
        instructions: ["Heat oil in wok.", "Add garlic and vegetables.", "Stir-fry until tender-crisp.", "Add sauce and serve over rice."]
    },
    "Falafel Wrap": {
        prepTime: "5 mins",
        cookTime: "0 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Falafel (store-bought)", "Tortillas", "Hummus", "Vegetables", "Tahini"],
        instructions: ["Warm falafel and tortillas.", "Spread hummus on tortillas.", "Add falafel and vegetables.", "Drizzle with tahini."]
    },
    "Veggie Pizza": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Pizza dough", "Tomato sauce", "Mozzarella", "Assorted vegetables", "Olive oil"],
        instructions: ["Roll out dough, add sauce and cheese.", "Top with vegetables.", "Bake at 450°F for 12-15 minutes."]
    },
    "Quinoa Bowl": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Quinoa", "Mixed vegetables", "Protein of choice", "Dressing", "Nuts/seeds"],
        instructions: ["Cook quinoa according to package.", "Prepare vegetables and protein.", "Assemble bowls with quinoa base.", "Top with dressing and nuts."]
    },
    "Veggie Pasta": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Pasta", "Mixed vegetables", "Olive oil", "Garlic", "Parmesan"],
        instructions: ["Cook pasta according to package.", "Sauté vegetables in oil with garlic.", "Toss pasta with vegetables.", "Top with parmesan."]
    },
    "Rice and Beans": {
        prepTime: "5 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Rice", "Black beans", "Onions", "Garlic", "Spices"],
        instructions: ["Cook rice according to package.", "Heat beans with sautéed onions and garlic.", "Season with spices.", "Serve beans over rice."]
    },
    "Stuffed Bell Peppers": {
        prepTime: "20 mins",
        cookTime: "30 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: ["Bell peppers", "Rice", "Ground meat or beans", "Cheese", "Seasonings"],
        instructions: ["Hollow out peppers.", "Mix rice with protein and seasonings.", "Stuff peppers with mixture.", "Bake at 375°F for 25-30 minutes."]
    },
    "Vegetable Curry": {
        prepTime: "15 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Mixed vegetables", "Coconut milk", "Curry paste", "Onions", "Rice"],
        instructions: ["Sauté onions until soft.", "Add curry paste and cook 1 minute.", "Add vegetables and coconut milk.", "Simmer until tender, serve over rice."]
    },
    "Caprese Salad": {
        prepTime: "10 mins",
        cookTime: "0 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Fresh mozzarella", "Tomatoes", "Fresh basil", "Olive oil", "Balsamic vinegar"],
        instructions: ["Slice mozzarella and tomatoes.", "Arrange alternating with basil leaves.", "Drizzle with oil and vinegar.", "Season with salt and pepper."]
    },
    "Lentil Soup": {
        prepTime: "10 mins",
        cookTime: "30 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: ["Lentils", "Vegetables", "Vegetable broth", "Herbs", "Spices"],
        instructions: ["Sauté vegetables until soft.", "Add lentils and broth.", "Bring to boil, then simmer 25 minutes.", "Season with herbs and spices."]
    },
    "Mushroom Risotto": {
        prepTime: "10 mins",
        cookTime: "30 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: ["Arborio rice", "Mushrooms", "Vegetable broth", "White wine", "Parmesan"],
        instructions: ["Sauté mushrooms, set aside.", "Cook rice, adding warm broth gradually.", "Stir frequently until creamy.", "Add mushrooms and parmesan."]
    },
    "Black Bean Tacos": {
        prepTime: "10 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Black beans", "Taco shells", "Lettuce", "Tomatoes", "Cheese", "Avocado"],
        instructions: ["Heat black beans with spices.", "Warm taco shells.", "Fill with beans and vegetables.", "Top with cheese and avocado."]
    },
    "Sweet Potato Buddha Bowl": {
        prepTime: "15 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Sweet potatoes", "Quinoa", "Greens", "Chickpeas", "Tahini dressing"],
        instructions: ["Roast cubed sweet potatoes at 400°F.", "Cook quinoa according to package.", "Arrange in bowls with greens and chickpeas.", "Drizzle with tahini dressing."]
    },
    "Zucchini Noodles": {
        prepTime: "10 mins",
        cookTime: "5 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Zucchini", "Olive oil", "Garlic", "Cherry tomatoes", "Basil"],
        instructions: ["Spiralize zucchini into noodles.", "Sauté garlic in oil.", "Add zucchini noodles and tomatoes.", "Cook 2-3 minutes, garnish with basil."]
    },
    "Chickpea Curry": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Chickpeas", "Coconut milk", "Curry spices", "Onions", "Tomatoes"],
        instructions: ["Sauté onions until soft.", "Add spices and cook 1 minute.", "Add tomatoes and chickpeas.", "Simmer in coconut milk 15 minutes."]
    },
    "Stuffed Portobello Mushrooms": {
        prepTime: "15 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Large portobello caps", "Quinoa", "Vegetables", "Cheese", "Herbs"],
        instructions: ["Remove mushroom stems.", "Mix quinoa with vegetables and herbs.", "Stuff mushroom caps.", "Bake at 375°F for 15-20 minutes."]
    },
    "Mediterranean Quinoa Salad": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Quinoa", "Cucumbers", "Tomatoes", "Olives", "Feta cheese", "Lemon dressing"],
        instructions: ["Cook quinoa and let cool.", "Dice vegetables.", "Mix all ingredients.", "Dress with lemon vinaigrette."]
    },
    "Baked Eggplant Parmesan": {
        prepTime: "20 mins",
        cookTime: "30 mins",
        difficulty: "Medium",
        servings: "4",
        ingredients: ["Eggplant", "Marinara sauce", "Mozzarella", "Parmesan", "Breadcrumbs"],
        instructions: ["Slice and salt eggplant.", "Bread and bake until golden.", "Layer with sauce and cheese.", "Bake until bubbly."]
    },
    "Asian Lettuce Wraps": {
        prepTime: "15 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Lettuce leaves", "Ground protein", "Asian sauce", "Water chestnuts", "Green onions"],
        instructions: ["Cook protein with sauce.", "Add water chestnuts.", "Serve in lettuce cups.", "Garnish with green onions."]
    },
    "Coconut Curry Soup": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: ["Coconut milk", "Vegetables", "Curry paste", "Vegetable broth", "Herbs"],
        instructions: ["Heat curry paste in pot.", "Add coconut milk and broth.", "Add vegetables and simmer.", "Garnish with fresh herbs."]
    }
'@

$newContent = $content.Substring(0, $insertionPoint) + "," + $newRecipes + "`n" + $content.Substring($insertionPoint)
$newContent | Set-Content "script.js"
Write-Host "Successfully added Mega Batch: 30 more recipes!"
Write-Host "Total recipes now: ~130"
Write-Host "Remaining: ~105" 