// Recipe database with actual cooking instructions
const recipeDatabase = {
    "Spaghetti Marinara": {
        prepTime: "15 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb spaghetti pasta",
            "2 tbsp olive oil",
            "4 cloves garlic, minced",
            "1 can (28 oz) crushed tomatoes",
            "1 tsp dried basil",
            "1/2 tsp dried oregano",
            "Salt and pepper to taste",
            "Fresh basil leaves for garnish",
            "Grated Parmesan cheese (optional)"
        ],
        instructions: [
            "Bring a large pot of salted water to boil. Cook spaghetti according to package directions.",
            "While pasta cooks, heat olive oil in a large skillet over medium heat.",
            "Add minced garlic and sauté for 1 minute until fragrant.",
            "Add crushed tomatoes, dried basil, and oregano. Season with salt and pepper.",
            "Simmer sauce for 15-20 minutes, stirring occasionally.",
            "Drain pasta and add to the sauce. Toss to combine.",
            "Serve hot, garnished with fresh basil and Parmesan cheese if desired."
        ]
    },
    "Veggie Stir Fry": {
        prepTime: "15 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "3-4",
        ingredients: [
            "2 tbsp vegetable oil",
            "1 bell pepper, sliced",
            "1 cup broccoli florets",
            "1 carrot, julienned",
            "1 zucchini, sliced",
            "2 cloves garlic, minced",
            "1 tbsp ginger, minced",
            "3 tbsp soy sauce",
            "1 tbsp sesame oil",
            "1 tsp cornstarch",
            "Green onions for garnish"
        ],
        instructions: [
            "Heat vegetable oil in a large wok or skillet over high heat.",
            "Add garlic and ginger, stir-fry for 30 seconds.",
            "Add harder vegetables (carrot, broccoli) first, stir-fry for 2-3 minutes.",
            "Add bell pepper and zucchini, continue stir-frying for 2-3 minutes.",
            "Mix soy sauce, sesame oil, and cornstarch in a small bowl.",
            "Pour sauce over vegetables and toss to coat.",
            "Cook for another 1-2 minutes until sauce thickens slightly.",
            "Garnish with green onions and serve immediately over rice."
        ]
    },
    "Rice Bowl": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "2",
        ingredients: [
            "1 cup jasmine rice",
            "2 cups vegetable broth",
            "1 avocado, sliced",
            "1 cucumber, diced",
            "1 cup edamame, cooked",
            "1 carrot, shredded",
            "2 tbsp sesame seeds",
            "3 tbsp soy sauce",
            "1 tbsp rice vinegar",
            "1 tsp sesame oil",
            "1 tsp honey"
        ],
        instructions: [
            "Cook rice in vegetable broth according to package directions.",
            "While rice cooks, prepare vegetables: slice avocado, dice cucumber, shred carrot.",
            "Cook edamame according to package directions if frozen.",
            "Make dressing by whisking together soy sauce, rice vinegar, sesame oil, and honey.",
            "Fluff cooked rice with a fork and divide between bowls.",
            "Arrange avocado, cucumber, edamame, and carrot over rice.",
            "Drizzle with dressing and sprinkle with sesame seeds.",
            "Serve immediately while rice is warm."
        ]
    },
    "Grilled Chicken Breast": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 boneless chicken breasts",
            "3 tbsp olive oil",
            "2 tsp garlic powder",
            "1 tsp paprika",
            "1 tsp dried thyme",
            "Salt and pepper to taste",
            "1 lemon, juiced",
            "Fresh herbs for garnish"
        ],
        instructions: [
            "Preheat grill or grill pan to medium-high heat.",
            "Pound chicken breasts to even thickness.",
            "Mix olive oil, garlic powder, paprika, thyme, salt, and pepper in a bowl.",
            "Coat chicken with the seasoning mixture.",
            "Grill chicken for 6-7 minutes per side until internal temp reaches 165°F.",
            "Let rest for 5 minutes before slicing.",
            "Drizzle with lemon juice and garnish with fresh herbs."
        ]
    },
    "Beef and Broccoli": {
        prepTime: "20 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb beef sirloin, sliced thin",
            "4 cups broccoli florets",
            "3 tbsp vegetable oil",
            "3 cloves garlic, minced",
            "1 tbsp fresh ginger, minced",
            "1/4 cup soy sauce",
            "2 tbsp oyster sauce",
            "1 tbsp cornstarch",
            "1 tsp sesame oil",
            "Cooked rice for serving"
        ],
        instructions: [
            "Heat 1 tbsp oil in a large skillet over high heat.",
            "Add beef and cook for 2-3 minutes until browned. Remove and set aside.",
            "Add remaining oil to pan, then add broccoli and cook for 3-4 minutes.",
            "Add garlic and ginger, cook for 1 minute.",
            "Mix soy sauce, oyster sauce, and cornstarch in a small bowl.",
            "Return beef to pan, add sauce mixture and sesame oil.",
            "Stir-fry for 2-3 minutes until sauce thickens.",
            "Serve immediately over rice."
        ]
    },
    "Baked Salmon": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 salmon fillets (6 oz each)",
            "2 tbsp olive oil",
            "2 lemons, sliced",
            "3 cloves garlic, minced",
            "1 tsp dried dill",
            "Salt and pepper to taste",
            "1 tbsp butter",
            "Fresh parsley for garnish"
        ],
        instructions: [
            "Preheat oven to 400°F (200°C).",
            "Line a baking sheet with parchment paper.",
            "Place salmon fillets on the baking sheet.",
            "Drizzle with olive oil and season with salt, pepper, and dill.",
            "Top each fillet with minced garlic and a pat of butter.",
            "Arrange lemon slices around and on top of salmon.",
            "Bake for 15-20 minutes until fish flakes easily.",
            "Garnish with fresh parsley before serving."
        ]
    },
    "Turkey Meatballs": {
        prepTime: "20 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4-6",
        ingredients: [
            "1 lb ground turkey",
            "1/2 cup breadcrumbs",
            "1 egg, beaten",
            "1/4 cup onion, finely diced",
            "2 cloves garlic, minced",
            "1 tsp Italian seasoning",
            "Salt and pepper to taste",
            "2 tbsp olive oil",
            "2 cups marinara sauce"
        ],
        instructions: [
            "Preheat oven to 375°F (190°C).",
            "Mix ground turkey, breadcrumbs, egg, onion, garlic, and seasonings in a bowl.",
            "Form mixture into 20-24 meatballs.",
            "Heat olive oil in an oven-safe skillet over medium heat.",
            "Brown meatballs on all sides, about 8 minutes total.",
            "Pour marinara sauce over meatballs.",
            "Transfer skillet to oven and bake for 15 minutes.",
            "Serve over pasta or with crusty bread."
        ]
    },
    "Chicken Fried Rice": {
        prepTime: "15 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "3 cups cooked rice (preferably day-old)",
            "2 chicken breasts, diced",
            "3 eggs, beaten",
            "1 cup frozen peas and carrots",
            "3 green onions, chopped",
            "3 cloves garlic, minced",
            "3 tbsp soy sauce",
            "2 tbsp vegetable oil",
            "1 tsp sesame oil"
        ],
        instructions: [
            "Heat 1 tbsp oil in a large skillet or wok over high heat.",
            "Add diced chicken and cook until done, about 5-6 minutes. Remove and set aside.",
            "Add beaten eggs to pan and scramble. Remove and set aside.",
            "Add remaining oil to pan, then add garlic and cook for 30 seconds.",
            "Add rice, breaking up any clumps, and cook for 2-3 minutes.",
            "Add peas, carrots, chicken, and eggs back to pan.",
            "Stir in soy sauce and sesame oil.",
            "Garnish with green onions and serve hot."
        ]
    },
    "Pork Tenderloin": {
        prepTime: "15 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 pork tenderloins (1 lb each)",
            "2 tbsp olive oil",
            "2 tsp garlic powder",
            "1 tsp dried rosemary",
            "1 tsp dried thyme",
            "1 tsp paprika",
            "Salt and pepper to taste",
            "1 tbsp honey",
            "1 tbsp Dijon mustard"
        ],
        instructions: [
            "Preheat oven to 425°F (220°C).",
            "Mix garlic powder, rosemary, thyme, paprika, salt, and pepper in a bowl.",
            "Rub pork with olive oil, then coat with spice mixture.",
            "Heat an oven-safe skillet over medium-high heat.",
            "Sear pork on all sides, about 8 minutes total.",
            "Mix honey and mustard, brush over pork.",
            "Transfer skillet to oven and roast for 12-15 minutes until internal temp reaches 145°F.",
            "Let rest 5 minutes before slicing."
        ]
    },
    "Shrimp Scampi": {
        prepTime: "10 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb large shrimp, peeled and deveined",
            "12 oz linguine pasta",
            "6 cloves garlic, minced",
            "1/2 cup white wine",
            "4 tbsp butter",
            "3 tbsp olive oil",
            "1/4 cup lemon juice",
            "1/4 cup fresh parsley, chopped",
            "Red pepper flakes to taste"
        ],
        instructions: [
            "Cook linguine according to package directions. Reserve 1/2 cup pasta water.",
            "Heat olive oil in a large skillet over medium-high heat.",
            "Add shrimp and cook for 1-2 minutes per side until pink. Remove and set aside.",
            "Add garlic to the same pan and cook for 1 minute.",
            "Add wine and let it reduce by half.",
            "Add butter, lemon juice, and red pepper flakes.",
            "Return shrimp to pan along with drained pasta.",
            "Toss with parsley and serve immediately."
        ]
    },
    "Stuffed Bell Peppers": {
        prepTime: "20 mins",
        cookTime: "30 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 large bell peppers, tops cut and seeds removed",
            "1 lb ground beef",
            "1 cup cooked rice",
            "1 onion, diced",
            "2 cloves garlic, minced",
            "1 can (14 oz) diced tomatoes",
            "1 cup shredded cheese",
            "1 tsp Italian seasoning",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Preheat oven to 375°F (190°C).",
            "Bring a large pot of water to boil. Blanch peppers for 3-4 minutes.",
            "Brown ground beef in a large skillet over medium heat.",
            "Add onion and garlic, cook until softened.",
            "Stir in rice, diced tomatoes, half the cheese, and seasonings.",
            "Stuff each pepper with the meat mixture.",
            "Place in a baking dish with a little water in the bottom.",
            "Cover and bake for 25 minutes. Top with remaining cheese and bake 5 more minutes."
        ]
    },
    "Chicken Parmesan": {
        prepTime: "20 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken breasts, pounded thin",
            "1 cup Italian breadcrumbs",
            "1/2 cup grated Parmesan cheese",
            "2 eggs, beaten",
            "1/2 cup flour",
            "1/4 cup olive oil",
            "2 cups marinara sauce",
            "1 cup mozzarella cheese, shredded",
            "Fresh basil for garnish"
        ],
        instructions: [
            "Preheat oven to 425°F (220°C).",
            "Set up breading station: flour in one dish, beaten eggs in another, breadcrumbs mixed with Parmesan in a third.",
            "Dredge each chicken breast in flour, then egg, then breadcrumb mixture.",
            "Heat olive oil in a large oven-safe skillet over medium-high heat.",
            "Cook chicken for 3-4 minutes per side until golden.",
            "Top each piece with marinara sauce and mozzarella cheese.",
            "Transfer to oven and bake for 15 minutes until cheese is bubbly.",
            "Garnish with fresh basil before serving."
        ]
    },
    "Fish Tacos": {
        prepTime: "15 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb white fish fillets (cod or tilapia)",
            "1 tsp chili powder",
            "1/2 tsp cumin",
            "Salt and pepper to taste",
            "2 tbsp olive oil",
            "8 small corn tortillas",
            "2 cups cabbage, shredded",
            "1 avocado, sliced",
            "1/4 cup cilantro, chopped",
            "Lime wedges for serving"
        ],
        instructions: [
            "Season fish with chili powder, cumin, salt, and pepper.",
            "Heat olive oil in a large skillet over medium-high heat.",
            "Cook fish for 3-4 minutes per side until it flakes easily.",
            "Break fish into chunks.",
            "Warm tortillas in a dry skillet or microwave.",
            "Fill each tortilla with fish, cabbage, and avocado.",
            "Garnish with cilantro and serve with lime wedges.",
            "Serve immediately while fish is warm."
        ]
    },
    "Beef Tacos": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4-6",
        ingredients: [
            "1 lb ground beef",
            "1 packet taco seasoning",
            "3/4 cup water",
            "12 taco shells or flour tortillas",
            "1 cup lettuce, shredded",
            "1 cup tomatoes, diced",
            "1 cup shredded cheese",
            "1/2 cup sour cream",
            "1/4 cup onion, diced",
            "Salsa for serving"
        ],
        instructions: [
            "Brown ground beef in a large skillet over medium-high heat.",
            "Drain excess fat from the pan.",
            "Add taco seasoning and water, stir to combine.",
            "Simmer for 5-7 minutes until sauce thickens.",
            "Warm taco shells according to package directions.",
            "Fill shells with seasoned beef.",
            "Top with lettuce, tomatoes, cheese, sour cream, and onion.",
            "Serve with salsa on the side."
        ]
    },
    "Chicken Caesar Salad": {
        prepTime: "20 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 chicken breasts",
            "6 cups romaine lettuce, chopped",
            "1/2 cup Caesar dressing",
            "1/2 cup croutons",
            "1/4 cup Parmesan cheese, grated",
            "2 tbsp olive oil",
            "Salt and pepper to taste",
            "1 lemon, cut into wedges"
        ],
        instructions: [
            "Season chicken breasts with salt and pepper.",
            "Heat olive oil in a skillet over medium-high heat.",
            "Cook chicken for 6-7 minutes per side until cooked through.",
            "Let chicken rest for 5 minutes, then slice.",
            "In a large bowl, toss romaine lettuce with Caesar dressing.",
            "Top with sliced chicken, croutons, and Parmesan cheese.",
            "Serve immediately with lemon wedges.",
            "Add extra dressing if desired."
        ]
    },
    "Sloppy Joes": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4-6",
        ingredients: [
            "1 lb ground beef",
            "1 onion, diced",
            "1 bell pepper, diced",
            "3 cloves garlic, minced",
            "3/4 cup ketchup",
            "2 tbsp brown sugar",
            "1 tbsp Worcestershire sauce",
            "1 tbsp yellow mustard",
            "6 hamburger buns",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Brown ground beef in a large skillet over medium-high heat.",
            "Add onion and bell pepper, cook until softened, about 5 minutes.",
            "Add garlic and cook for 1 minute.",
            "Stir in ketchup, brown sugar, Worcestershire sauce, and mustard.",
            "Season with salt and pepper.",
            "Simmer for 5-7 minutes until sauce thickens.",
            "Toast hamburger buns if desired.",
            "Serve meat mixture on buns."
        ]
    },
    "Chicken Noodle Soup": {
        prepTime: "15 mins",
        cookTime: "30 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: [
            "8 cups chicken broth",
            "2 chicken breasts",
            "2 cups egg noodles",
            "2 carrots, sliced",
            "2 celery stalks, diced",
            "1 onion, diced",
            "3 cloves garlic, minced",
            "2 tbsp olive oil",
            "1 tsp dried thyme",
            "Salt and pepper to taste",
            "Fresh parsley for garnish"
        ],
        instructions: [
            "Heat olive oil in a large pot over medium heat.",
            "Add onion, carrots, and celery. Cook for 5 minutes until softened.",
            "Add garlic and cook for 1 minute.",
            "Add chicken broth and bring to a boil.",
            "Add chicken breasts and simmer for 20 minutes.",
            "Remove chicken, shred when cool enough to handle.",
            "Add egg noodles to the pot and cook according to package directions.",
            "Return shredded chicken to pot, season with thyme, salt, and pepper.",
            "Serve hot, garnished with fresh parsley."
        ]
    },
    "BBQ Pulled Pork": {
        prepTime: "15 mins",
        cookTime: "4 hours",
        difficulty: "Easy",
        servings: "8",
        ingredients: [
            "3 lb pork shoulder",
            "2 tbsp brown sugar",
            "1 tbsp paprika",
            "1 tsp garlic powder",
            "1 tsp onion powder",
            "1 tsp chili powder",
            "1 tsp salt",
            "1/2 tsp black pepper",
            "1 cup BBQ sauce",
            "8 hamburger buns"
        ],
        instructions: [
            "Preheat oven to 300°F (150°C).",
            "Mix brown sugar, paprika, garlic powder, onion powder, chili powder, salt, and pepper.",
            "Rub spice mixture all over pork shoulder.",
            "Place pork in a roasting pan and cover tightly with foil.",
            "Cook for 3.5-4 hours until meat shreds easily.",
            "Remove pork and shred with two forks.",
            "Mix shredded pork with BBQ sauce.",
            "Serve on hamburger buns with extra BBQ sauce."
        ]
    },
    "Chicken Quesadillas": {
        prepTime: "15 mins",
        cookTime: "10 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 cooked chicken breasts, diced",
            "4 large flour tortillas",
            "2 cups shredded cheese (Mexican blend)",
            "1 bell pepper, diced",
            "1/2 onion, diced",
            "2 tbsp olive oil",
            "1 tsp cumin",
            "1/2 tsp chili powder",
            "Sour cream and salsa for serving"
        ],
        instructions: [
            "Heat 1 tbsp oil in a skillet over medium heat.",
            "Sauté bell pepper and onion until softened, about 5 minutes.",
            "Mix cooked chicken with vegetables, cumin, and chili powder.",
            "Place filling on half of each tortilla, top with cheese.",
            "Fold tortillas in half.",
            "Heat remaining oil in a large skillet over medium heat.",
            "Cook quesadillas for 2-3 minutes per side until golden and cheese melts.",
            "Cut into wedges and serve with sour cream and salsa."
        ]
    },
    "Meatball Subs": {
        prepTime: "10 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb frozen meatballs",
            "2 cups marinara sauce",
            "4 sub rolls",
            "1 cup mozzarella cheese, shredded",
            "1/4 cup Parmesan cheese, grated",
            "2 tbsp olive oil",
            "1 tsp Italian seasoning",
            "Fresh basil for garnish"
        ],
        instructions: [
            "Preheat oven to 375°F (190°C).",
            "Heat meatballs and marinara sauce in a large skillet over medium heat.",
            "Simmer for 15-20 minutes until heated through.",
            "Slice sub rolls and brush with olive oil.",
            "Toast rolls in oven for 5 minutes.",
            "Fill each roll with meatballs and sauce.",
            "Top with mozzarella and Parmesan cheese.",
            "Return to oven for 5 minutes until cheese melts. Garnish with basil."
        ]
    },
    "Chicken and Rice Casserole": {
        prepTime: "15 mins",
        cookTime: "45 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: [
            "2 cups cooked chicken, diced",
            "1 cup long-grain white rice",
            "2 cups chicken broth",
            "1 can cream of mushroom soup",
            "1 cup frozen mixed vegetables",
            "1 cup shredded cheese",
            "1/2 onion, diced",
            "2 cloves garlic, minced",
            "1 tsp dried thyme",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Preheat oven to 350°F (175°C).",
            "In a large baking dish, combine rice, chicken broth, cream of mushroom soup.",
            "Add chicken, mixed vegetables, onion, garlic, and thyme.",
            "Season with salt and pepper, stir well.",
            "Cover tightly with foil and bake for 35 minutes.",
            "Remove foil, top with cheese.",
            "Bake uncovered for 10 more minutes until cheese melts.",
            "Let stand 5 minutes before serving."
        ]
    },
    "Baked Ziti": {
        prepTime: "20 mins",
        cookTime: "30 mins",
        difficulty: "Easy",
        servings: "8",
        ingredients: [
            "1 lb ziti pasta",
            "1 lb ground Italian sausage",
            "3 cups marinara sauce",
            "15 oz ricotta cheese",
            "2 cups mozzarella cheese, shredded",
            "1/2 cup Parmesan cheese, grated",
            "1 egg",
            "2 cloves garlic, minced",
            "1 tsp Italian seasoning",
            "Fresh basil for garnish"
        ],
        instructions: [
            "Preheat oven to 375°F (190°C). Cook pasta according to package directions.",
            "Brown Italian sausage in a large skillet, drain fat.",
            "Add marinara sauce to sausage and simmer 10 minutes.",
            "Mix ricotta cheese, egg, garlic, and Italian seasoning in a bowl.",
            "In a baking dish, layer half the pasta, all the ricotta mixture, half the sauce.",
            "Add remaining pasta, remaining sauce, and top with mozzarella and Parmesan.",
            "Cover and bake 20 minutes, then uncover and bake 10 more minutes.",
            "Let rest 10 minutes before serving. Garnish with basil."
        ]
    },
    "Tuna Melts": {
        prepTime: "10 mins",
        cookTime: "5 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "2 cans (5 oz each) tuna in water, drained",
            "1/4 cup mayonnaise",
            "2 celery stalks, diced",
            "1/4 red onion, finely diced",
            "1 tbsp lemon juice",
            "8 slices bread",
            "4 slices cheese (cheddar or Swiss)",
            "2 tomatoes, sliced",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Preheat broiler.",
            "Mix tuna, mayonnaise, celery, onion, and lemon juice in a bowl.",
            "Season with salt and pepper.",
            "Toast bread slices until golden brown.",
            "Spread tuna mixture on 4 slices of toast.",
            "Top with tomato slices and cheese.",
            "Place under broiler for 2-3 minutes until cheese melts.",
            "Serve immediately while hot."
        ]
    },
    "Chicken Enchiladas": {
        prepTime: "25 mins",
        cookTime: "25 mins",
        difficulty: "Easy",
        servings: "6",
        ingredients: [
            "3 cups cooked chicken, shredded",
            "8 flour tortillas",
            "2 cups enchilada sauce",
            "2 cups Mexican cheese blend, shredded",
            "1/2 cup onion, diced",
            "1 can (4 oz) green chiles",
            "1/2 cup sour cream",
            "1 tsp cumin",
            "Cilantro and lime for garnish"
        ],
        instructions: [
            "Preheat oven to 375°F (190°C).",
            "Mix chicken, onion, green chiles, sour cream, cumin, and 1 cup cheese.",
            "Spread 1/2 cup enchilada sauce in bottom of baking dish.",
            "Fill each tortilla with chicken mixture and roll up.",
            "Place seam-side down in baking dish.",
            "Pour remaining enchilada sauce over top, sprinkle with remaining cheese.",
            "Cover and bake 20 minutes, then uncover and bake 5 more minutes.",
            "Garnish with cilantro and serve with lime wedges."
        ]
    },
    "Beef Stew": {
        prepTime: "20 mins",
        cookTime: "2 hours",
        difficulty: "Easy",
        servings: "6",
        ingredients: [
            "2 lbs beef stew meat, cubed",
            "4 cups beef broth",
            "4 potatoes, cubed",
            "3 carrots, sliced",
            "2 celery stalks, diced",
            "1 onion, diced",
            "3 cloves garlic, minced",
            "2 tbsp tomato paste",
            "2 tbsp flour",
            "2 tbsp olive oil",
            "1 tsp dried thyme",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Heat olive oil in a large pot over medium-high heat.",
            "Brown beef on all sides, about 8 minutes total.",
            "Add onion and garlic, cook for 3 minutes.",
            "Stir in flour and tomato paste, cook for 1 minute.",
            "Add beef broth, thyme, salt, and pepper. Bring to a boil.",
            "Reduce heat, cover and simmer for 1.5 hours.",
            "Add potatoes, carrots, and celery.",
            "Simmer 30 more minutes until vegetables are tender."
        ]
    },
    "Chicken Teriyaki Bowl": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken thighs, boneless and skinless",
            "2 cups jasmine rice",
            "1/2 cup teriyaki sauce",
            "2 tbsp vegetable oil",
            "1 cup broccoli florets",
            "1 bell pepper, sliced",
            "2 green onions, chopped",
            "1 tbsp sesame seeds",
            "1 tsp garlic powder"
        ],
        instructions: [
            "Cook rice according to package directions.",
            "Season chicken with garlic powder, salt, and pepper.",
            "Heat oil in a large skillet over medium-high heat.",
            "Cook chicken for 6-7 minutes per side until cooked through.",
            "Remove chicken and slice.",
            "Add broccoli and bell pepper to same pan, stir-fry for 3-4 minutes.",
            "Return chicken to pan, add teriyaki sauce.",
            "Serve over rice, garnish with green onions and sesame seeds."
        ]
    },
    "Pork Chops": {
        prepTime: "10 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 bone-in pork chops",
            "2 tbsp olive oil",
            "1 tsp garlic powder",
            "1 tsp paprika",
            "1 tsp dried thyme",
            "Salt and pepper to taste",
            "2 tbsp butter",
            "Fresh herbs for garnish"
        ],
        instructions: [
            "Season pork chops with garlic powder, paprika, thyme, salt, and pepper.",
            "Heat olive oil in a large skillet over medium-high heat.",
            "Cook pork chops for 4-5 minutes per side until internal temp reaches 145°F.",
            "Add butter to pan and baste chops.",
            "Let rest for 3 minutes before serving.",
            "Garnish with fresh herbs.",
            "Serve with your favorite sides."
        ]
    },
    "Chicken Fajita Bowl": {
        prepTime: "20 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb chicken breast, sliced",
            "2 bell peppers, sliced",
            "1 onion, sliced",
            "2 cups cooked rice",
            "1 can black beans, drained",
            "1 avocado, sliced",
            "1/4 cup cilantro, chopped",
            "2 tbsp olive oil",
            "1 tsp chili powder",
            "1 tsp cumin",
            "Lime wedges for serving"
        ],
        instructions: [
            "Season chicken with chili powder, cumin, salt, and pepper.",
            "Heat 1 tbsp oil in a large skillet over high heat.",
            "Cook chicken until done, about 6-7 minutes. Remove and set aside.",
            "Add remaining oil to pan, cook peppers and onions until softened.",
            "Return chicken to pan, toss to combine.",
            "Serve over rice with black beans.",
            "Top with avocado and cilantro.",
            "Serve with lime wedges."
        ]
    },
    "Baked Cod": {
        prepTime: "10 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 cod fillets (6 oz each)",
            "2 tbsp olive oil",
            "1 lemon, sliced",
            "2 cloves garlic, minced",
            "1 tsp dried oregano",
            "1/2 tsp paprika",
            "Salt and pepper to taste",
            "Fresh parsley for garnish"
        ],
        instructions: [
            "Preheat oven to 400°F (200°C).",
            "Place cod fillets on a baking sheet lined with parchment.",
            "Drizzle with olive oil and season with salt, pepper, oregano, and paprika.",
            "Top with minced garlic and lemon slices.",
            "Bake for 15-20 minutes until fish flakes easily.",
            "Garnish with fresh parsley.",
            "Serve immediately with lemon wedges."
        ]
    },
    "Turkey Burger": {
        prepTime: "15 mins",
        cookTime: "12 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb ground turkey",
            "1/4 cup breadcrumbs",
            "1 egg",
            "1/4 onion, finely diced",
            "2 cloves garlic, minced",
            "1 tsp Worcestershire sauce",
            "Salt and pepper to taste",
            "4 hamburger buns",
            "Lettuce, tomato, and condiments for serving"
        ],
        instructions: [
            "Mix ground turkey, breadcrumbs, egg, onion, garlic, and Worcestershire sauce.",
            "Season with salt and pepper.",
            "Form into 4 patties.",
            "Heat a grill or skillet over medium-high heat.",
            "Cook patties for 5-6 minutes per side until internal temp reaches 165°F.",
            "Toast buns if desired.",
            "Serve burgers on buns with desired toppings."
        ]
    },
    "Chicken Marsala": {
        prepTime: "15 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken breasts, pounded thin",
            "1/2 cup flour",
            "4 tbsp butter",
            "2 tbsp olive oil",
            "8 oz mushrooms, sliced",
            "3/4 cup Marsala wine",
            "1/2 cup heavy cream",
            "Salt and pepper to taste",
            "Fresh parsley for garnish"
        ],
        instructions: [
            "Season chicken with salt and pepper, dredge in flour.",
            "Heat butter and oil in a large skillet over medium-high heat.",
            "Cook chicken for 4-5 minutes per side until golden. Remove and set aside.",
            "Add mushrooms to same pan, cook until softened.",
            "Add Marsala wine, scraping up browned bits.",
            "Stir in cream and simmer until sauce thickens.",
            "Return chicken to pan, simmer 2-3 minutes.",
            "Garnish with parsley and serve."
        ]
    },
    "Beef and Mushroom Skillet": {
        prepTime: "15 mins",
        cookTime: "20 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "1 lb ground beef",
            "8 oz mushrooms, sliced",
            "1 onion, diced",
            "3 cloves garlic, minced",
            "1 can cream of mushroom soup",
            "1/2 cup beef broth",
            "1 cup sour cream",
            "2 cups egg noodles, cooked",
            "2 tbsp olive oil",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Cook egg noodles according to package directions.",
            "Brown ground beef in a large skillet over medium-high heat. Remove and set aside.",
            "Add oil to same pan, cook mushrooms and onions until softened.",
            "Add garlic, cook for 1 minute.",
            "Stir in cream of mushroom soup and beef broth.",
            "Return beef to pan, add sour cream.",
            "Season with salt and pepper, simmer 5 minutes.",
            "Serve over cooked egg noodles."
        ]
    },
    "Chicken Piccata": {
        prepTime: "15 mins",
        cookTime: "15 mins",
        difficulty: "Easy",
        servings: "4",
        ingredients: [
            "4 chicken breasts, pounded thin",
            "1/2 cup flour",
            "4 tbsp butter",
            "2 tbsp olive oil",
            "1/3 cup lemon juice",
            "1/2 cup chicken broth",
            "1/4 cup capers",
            "2 tbsp fresh parsley, chopped",
            "Salt and pepper to taste"
        ],
        instructions: [
            "Season chicken with salt and pepper, dredge in flour.",
            "Heat butter and oil in a large skillet over medium-high heat.",
            "Cook chicken for 3-4 minutes per side until golden. Remove and set aside.",
            "Add lemon juice and chicken broth to pan, scraping up browned bits.",
            "Add capers and simmer until sauce reduces slightly.",
            "Return chicken to pan, simmer 2-3 minutes.",
            "Garnish with fresh parsley.",
            "Serve immediately."
        ]
    }
};

// Meal data for different categories with dietary restriction tags
const mealData = {
    entrees: [
        { name: "Spaghetti and Meatballs", emoji: "🍝", dietary: ["none", "high-protein"] },
        { name: "Chicken Parmesan", emoji: "🍗", dietary: ["none", "high-protein"] },
        { name: "Beef Tacos", emoji: "🌮", dietary: ["none", "high-protein"] },
        { name: "Grilled Cheese & Tomato Soup", emoji: "🥪", dietary: ["vegetarian"] },
        { name: "Caesar Salad", emoji: "🥗", dietary: ["vegetarian", "healthy", "low-carb"] },
        { name: "Chicken Noodle Soup", emoji: "🍲", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Hamburger and Fries", emoji: "🍔", dietary: ["none", "high-protein"] },
        { name: "Pizza Margherita", emoji: "🍕", dietary: ["vegetarian"] },
        { name: "Fish and Chips", emoji: "🐟", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Fried Chicken", emoji: "🍗", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Beef Stir Fry", emoji: "🥘", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Quesadilla", emoji: "🌮", dietary: ["none", "high-protein"] },
        { name: "Meatloaf", emoji: "🥩", dietary: ["none", "high-protein", "low-carb"] },
        { name: "BBQ Ribs", emoji: "🍖", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Chicken Wings", emoji: "🍗", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Lasagna", emoji: "🍝", dietary: ["vegetarian", "high-protein"] },
        { name: "Chili con Carne", emoji: "🌶️", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Beef Burrito", emoji: "🌯", dietary: ["none", "high-protein"] },
        { name: "Pancakes", emoji: "🥞", dietary: ["vegetarian"] },
        { name: "French Toast", emoji: "🍞", dietary: ["vegetarian"] },
        { name: "Scrambled Eggs and Bacon", emoji: "🍳", dietary: ["none", "high-protein", "low-carb"] },
        { name: "Chicken Teriyaki", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Beef Stroganoff", emoji: "🍝", dietary: ["none", "high-protein"] },
        { name: "Chicken Fajitas", emoji: "🌮", dietary: ["none", "healthy", "high-protein", "low-carb"] },
        { name: "Mac and Cheese", emoji: "🧀", dietary: ["vegetarian"] },
        { name: "Pot Roast", emoji: "🥩", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Chicken Alfredo", emoji: "🍝", dietary: ["none", "high-protein"] },
        { name: "Tuna Sandwich", emoji: "🥪", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Steak Dinner", emoji: "🥩", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Chicken Curry", emoji: "🍛", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Shepherd's Pie", emoji: "🥧", dietary: ["none", "healthy", "high-protein"] },
        { name: "Fish Tacos", emoji: "🌮", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Chicken Sandwich", emoji: "🥪", dietary: ["none", "high-protein"] },
        { name: "Beef Chili", emoji: "🍲", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Salad", emoji: "🥗", dietary: ["none", "healthy", "high-protein", "low-carb"] },
        { name: "Hot Dogs", emoji: "🌭", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Chicken Soup", emoji: "🍲", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "BLT Sandwich", emoji: "🥪", dietary: ["none", "high-protein"] },
        { name: "Sloppy Joes", emoji: "🥪", dietary: ["none", "high-protein"] },
        { name: "Chicken and Rice", emoji: "🍚", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Veggie Burger", emoji: "🍔", dietary: ["vegetarian", "vegan", "dairy-free", "healthy"] },
        { name: "Vegetable Stir Fry", emoji: "🥘", dietary: ["vegetarian", "vegan", "kosher", "halal", "dairy-free", "healthy", "low-carb"] },
        { name: "Falafel Wrap", emoji: "🌯", dietary: ["vegetarian", "vegan", "kosher", "halal", "dairy-free", "healthy", "high-protein"] },
        { name: "Veggie Pizza", emoji: "🍕", dietary: ["vegetarian", "healthy"] },
        { name: "Quinoa Bowl", emoji: "🥗", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Veggie Pasta", emoji: "🍝", dietary: ["vegetarian", "vegan", "dairy-free", "healthy"] },
        { name: "Rice and Beans", emoji: "🍚", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Stuffed Bell Peppers", emoji: "🫑", dietary: ["vegetarian", "vegan", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Vegetable Curry", emoji: "🍛", dietary: ["vegetarian", "vegan", "kosher", "halal", "dairy-free", "healthy", "low-carb"] },
        { name: "Caprese Salad", emoji: "🥗", dietary: ["vegetarian", "kosher", "healthy", "low-carb"] },
        { name: "Lentil Soup", emoji: "🍲", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Mushroom Risotto", emoji: "🍚", dietary: ["vegetarian", "vegan", "dairy-free", "healthy"] },
        { name: "Black Bean Tacos", emoji: "🌮", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Cauliflower Steaks", emoji: "🥗", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Sweet Potato Buddha Bowl", emoji: "🍲", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Zucchini Noodles", emoji: "🍝", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Chickpea Curry", emoji: "🍛", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Stuffed Portobello Mushrooms", emoji: "🍄", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Mediterranean Quinoa Salad", emoji: "🥗", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Baked Eggplant Parmesan", emoji: "🍆", dietary: ["vegetarian", "vegan", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Asian Lettuce Wraps", emoji: "🥬", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Coconut Curry Soup", emoji: "🥣", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Grilled Vegetable Platter", emoji: "🥕", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Grilled Chicken Breast", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Beef and Broccoli", emoji: "🥘", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Baked Salmon", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Turkey Meatballs", emoji: "🍝", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Chicken Fried Rice", emoji: "🍚", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Pork Tenderloin", emoji: "🥩", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Shrimp Scampi", emoji: "🍤", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Chicken and Rice Casserole", emoji: "🍲", dietary: ["none", "healthy", "high-protein"] },
        { name: "Baked Ziti", emoji: "🍝", dietary: ["vegetarian", "high-protein"] },
        { name: "Tuna Melts", emoji: "🥪", dietary: ["none", "high-protein"] },
        { name: "Chicken Enchiladas", emoji: "🌯", dietary: ["none", "high-protein"] },
        { name: "Beef Stew", emoji: "🍲", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Chicken Teriyaki Bowl", emoji: "🍚", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Pork Chops", emoji: "🥩", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Chicken Fajita Bowl", emoji: "🍲", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Baked Cod", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Turkey Burger", emoji: "🍔", dietary: ["none", "healthy", "high-protein"] },
        { name: "Chicken Marsala", emoji: "🍗", dietary: ["none", "high-protein"] },
        { name: "Beef and Mushroom Skillet", emoji: "🍳", dietary: ["none", "high-protein"] },
        { name: "Chicken Piccata", emoji: "🍗", dietary: ["none", "high-protein"] },
        { name: "Honey Garlic Chicken", emoji: "🍗", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Beef Fajitas", emoji: "🌮", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Lemon Herb Salmon", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Tikka Masala", emoji: "🍛", dietary: ["none", "high-protein"] },
        { name: "Beef Lo Mein", emoji: "🍜", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Grilled Shrimp Skewers", emoji: "🍤", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Cacciatore", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Beef Kabobs", emoji: "🍢", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Fish and Vegetables", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Stir Fry", emoji: "🥘", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Pork Fried Rice", emoji: "🍚", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Turkey Chili", emoji: "🌶️", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Caesar Salad", emoji: "🥗", dietary: ["none", "healthy", "high-protein", "low-carb"] },
        { name: "Beef Bulgogi", emoji: "🥘", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Salmon Teriyaki", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Chicken Pad Thai", emoji: "🍜", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Beef Gyros", emoji: "🥙", dietary: ["none", "high-protein"] },
        { name: "Grilled Tilapia", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Shawarma", emoji: "🥙", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Pork Stir Fry", emoji: "🥘", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Turkey Meatloaf", emoji: "🥩", dietary: ["none", "healthy", "high-protein"] },
        { name: "Chicken Pho", emoji: "🍜", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Beef Burritos", emoji: "🌯", dietary: ["none", "high-protein"] },
        { name: "Garlic Butter Shrimp", emoji: "🍤", dietary: ["none", "high-protein", "low-carb"] },
        { name: "Chicken Cordon Bleu", emoji: "🍗", dietary: ["none", "high-protein"] },
        { name: "Pork Carnitas", emoji: "🌮", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Fish Curry", emoji: "🍛", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Chicken Lettuce Wraps", emoji: "🥬", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Beef Ramen", emoji: "🍜", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Honey Glazed Ham", emoji: "🥩", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Chicken Satay", emoji: "🍢", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Pork Schnitzel", emoji: "🥩", dietary: ["none", "high-protein"] },
        { name: "Coconut Shrimp", emoji: "🍤", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Turkey Sandwich", emoji: "🥪", dietary: ["none", "healthy", "high-protein"] },
        { name: "Chicken Biryani", emoji: "🍚", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Beef Tostadas", emoji: "🌮", dietary: ["none", "high-protein"] },
        { name: "Lemon Chicken", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Pork Banh Mi", emoji: "🥖", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Cajun Shrimp", emoji: "🍤", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Parmigiana", emoji: "🍗", dietary: ["none", "high-protein"] },
        { name: "Beef Pho", emoji: "🍜", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Turkey Club", emoji: "🥪", dietary: ["none", "high-protein"] },
        { name: "Chicken Souvlaki", emoji: "🍢", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Pork Tenderloin Medallions", emoji: "🥩", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Blackened Fish", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Roulade", emoji: "🍗", dietary: ["none", "high-protein"] },
        { name: "Beef Short Ribs", emoji: "🍖", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Moroccan Chicken", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Pork Belly Bao", emoji: "🥟", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Mediterranean Chicken", emoji: "🍗", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Beef Empanadas", emoji: "🥟", dietary: ["none", "high-protein"] },
        { name: "Thai Curry Chicken", emoji: "🍛", dietary: ["none", "dairy-free", "healthy", "high-protein"] },
        { name: "Turkey Bolognese", emoji: "🍝", dietary: ["none", "healthy", "high-protein"] },
        { name: "Sesame Crusted Tuna", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Adobo", emoji: "🍗", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Lamb Chops", emoji: "🥩", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Korean BBQ Beef", emoji: "🥘", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Buffalo Chicken Wrap", emoji: "🌯", dietary: ["none", "high-protein"] },
        { name: "Teriyaki Pork", emoji: "🥩", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Cajun Catfish", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chicken Yakitori", emoji: "🍢", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Braised Beef", emoji: "🥩", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Herb Crusted Lamb", emoji: "🥩", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Chicken Vindaloo", emoji: "🍛", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Miso Glazed Salmon", emoji: "🐟", dietary: ["none", "dairy-free", "healthy", "high-protein"] }
    ],
    appetizers: [
        { name: "Buffalo Wings", emoji: "🍗", dietary: ["none", "high-protein", "low-carb"] },
        { name: "Mozzarella Sticks", emoji: "🧀", dietary: ["vegetarian", "high-protein"] },
        { name: "Nachos", emoji: "🧀", dietary: ["vegetarian"] },
        { name: "Onion Rings", emoji: "🧅", dietary: ["vegetarian", "dairy-free"] },
        { name: "Jalapeño Poppers", emoji: "🌶️", dietary: ["vegetarian", "high-protein", "low-carb"] },
        { name: "Chicken Tenders", emoji: "🍗", dietary: ["none", "dairy-free", "high-protein"] },
        { name: "Potato Skins", emoji: "🥔", dietary: ["vegetarian"] },
        { name: "Spinach Artichoke Dip", emoji: "🥬", dietary: ["vegetarian", "healthy", "low-carb"] },
        { name: "Loaded Fries", emoji: "🍟", dietary: ["vegetarian"] },
        { name: "Chicken Dip", emoji: "🍗", dietary: ["none", "high-protein", "low-carb"] },
        { name: "Deviled Eggs", emoji: "🥚", dietary: ["vegetarian", "high-protein", "low-carb"] },
        { name: "Stuffed Mushrooms", emoji: "🍄", dietary: ["vegetarian", "healthy", "low-carb"] },
        { name: "Shrimp Cocktail", emoji: "🍤", dietary: ["none", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Cheese and Crackers", emoji: "🧀", dietary: ["vegetarian", "high-protein"] },
        { name: "Chips and Salsa", emoji: "🍅", dietary: ["vegetarian", "vegan", "kosher", "halal", "dairy-free", "healthy"] },
        { name: "Guacamole and Chips", emoji: "🥑", dietary: ["vegetarian", "vegan", "kosher", "halal", "dairy-free", "healthy"] },
        { name: "Hummus and Pita", emoji: "🫘", dietary: ["vegetarian", "vegan", "kosher", "halal", "dairy-free", "healthy", "high-protein"] },
        { name: "Garlic Bread", emoji: "🍞", dietary: ["vegetarian"] },
        { name: "Bruschetta", emoji: "🍞", dietary: ["vegetarian", "vegan", "dairy-free", "healthy"] },
        { name: "Cheese Fries", emoji: "🍟", dietary: ["vegetarian"] },
        { name: "Mini Sliders", emoji: "🍔", dietary: ["none", "high-protein"] },
        { name: "Bacon Bites", emoji: "🥓", dietary: ["none", "dairy-free", "high-protein", "low-carb"] },
        { name: "Fried Pickles", emoji: "🥒", dietary: ["vegetarian", "vegan", "dairy-free"] },
        { name: "Chips and Dip", emoji: "🍟", dietary: ["vegetarian"] },
        { name: "Veggie Platter", emoji: "🥕", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] }
    ],
    sides: [
        { name: "French Fries", emoji: "🍟", dietary: ["vegetarian", "vegan", "dairy-free"] },
        { name: "Mashed Potatoes", emoji: "🥔", dietary: ["vegetarian"] },
        { name: "Coleslaw", emoji: "🥬", dietary: ["vegetarian", "healthy", "low-carb"] },
        { name: "Corn on the Cob", emoji: "🌽", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy"] },
        { name: "Green Beans", emoji: "🫛", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Baked Potato", emoji: "🥔", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy"] },
        { name: "Rice Pilaf", emoji: "🍚", dietary: ["vegetarian", "vegan", "kosher", "halal", "dairy-free", "healthy"] },
        { name: "Garlic Bread", emoji: "🍞", dietary: ["vegetarian"] },
        { name: "Garden Salad", emoji: "🥗", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Onion Rings", emoji: "🧅", dietary: ["vegetarian", "dairy-free"] },
        { name: "Sweet Potato Fries", emoji: "🍠", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy"] },
        { name: "Steamed Broccoli", emoji: "🥦", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Dinner Rolls", emoji: "🍞", dietary: ["vegetarian"] },
        { name: "Baked Beans", emoji: "🫘", dietary: ["vegetarian", "vegan", "dairy-free", "healthy", "high-protein"] },
        { name: "Potato Salad", emoji: "🥔", dietary: ["vegetarian"] },
        { name: "Roasted Vegetables", emoji: "🥕", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Stuffing", emoji: "🍞", dietary: ["vegetarian"] },
        { name: "Mozzarella Bread", emoji: "🧀", dietary: ["vegetarian", "high-protein"] },
        { name: "Caesar Salad", emoji: "🥗", dietary: ["vegetarian", "healthy", "low-carb"] },
        { name: "Mac and Cheese", emoji: "🧀", dietary: ["vegetarian", "high-protein"] },
        { name: "Coconut Rice", emoji: "🍚", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy"] }
    ],
    desserts: [
        { name: "Chocolate Chip Cookies", emoji: "🍪", dietary: ["vegetarian"] },
        { name: "Brownies", emoji: "🍫", dietary: ["vegetarian"] },
        { name: "Apple Pie", emoji: "🥧", dietary: ["vegetarian"] },
        { name: "Chocolate Cake", emoji: "🎂", dietary: ["vegetarian"] },
        { name: "Cheesecake", emoji: "🧀", dietary: ["vegetarian", "high-protein", "low-carb"] },
        { name: "Chocolate Chip Muffins", emoji: "🧁", dietary: ["vegetarian"] },
        { name: "Banana Bread", emoji: "🍌", dietary: ["vegetarian"] },
        { name: "Ice Cream Sundae", emoji: "🍨", dietary: ["vegetarian"] },
        { name: "Strawberry Shortcake", emoji: "🍰", dietary: ["vegetarian"] },
        { name: "Chocolate Mousse", emoji: "🍫", dietary: ["vegetarian", "low-carb"] },
        { name: "Apple Crisp", emoji: "🍎", dietary: ["vegetarian", "healthy"] },
        { name: "Tiramisu", emoji: "☕", dietary: ["vegetarian"] },
        { name: "Lemon Bars", emoji: "🍋", dietary: ["vegetarian"] },
        { name: "Chocolate Chip Pancakes", emoji: "🥞", dietary: ["vegetarian"] },
        { name: "Peanut Butter Cookies", emoji: "🥜", dietary: ["vegetarian", "high-protein"] },
        { name: "Fruit Salad", emoji: "🍓", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Cinnamon Rolls", emoji: "🌀", dietary: ["vegetarian"] },
        { name: "Key Lime Pie", emoji: "🥧", dietary: ["vegetarian"] },
        { name: "Chocolate Chip Ice Cream", emoji: "🍦", dietary: ["vegetarian"] },
        { name: "Peach Cobbler", emoji: "🍑", dietary: ["vegetarian"] },
        { name: "Sugar Cookies", emoji: "🍪", dietary: ["vegetarian"] },
        { name: "Bread Pudding", emoji: "🍮", dietary: ["vegetarian"] },
        { name: "Chocolate Truffles", emoji: "🍫", dietary: ["vegetarian", "low-carb"] },
        { name: "Rice Pudding", emoji: "🍚", dietary: ["vegetarian", "gluten-free"] },
        { name: "Greek Yogurt with Berries", emoji: "🫐", dietary: ["vegetarian", "gluten-free", "healthy", "high-protein", "low-carb"] },
        { name: "Chia Pudding", emoji: "🍮", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Dark Chocolate Avocado Mousse", emoji: "🥑", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Baked Apples with Cinnamon", emoji: "🍎", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "low-carb"] },
        { name: "Coconut Energy Balls", emoji: "🥥", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Berry Parfait", emoji: "🍓", dietary: ["vegetarian", "gluten-free", "healthy", "high-protein"] },
        { name: "Frozen Yogurt Bark", emoji: "🧊", dietary: ["vegetarian", "gluten-free", "healthy", "high-protein", "low-carb"] },
        { name: "Banana Nice Cream", emoji: "🍌", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy"] },
        { name: "Protein Smoothie Bowl", emoji: "🥤", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Mixed Berry Crumble", emoji: "🫐", dietary: ["vegetarian", "healthy"] },
        { name: "Oatmeal Cookies", emoji: "🍪", dietary: ["vegetarian", "healthy", "high-protein"] },
        { name: "Quinoa Chocolate Mousse", emoji: "🍫", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein", "low-carb"] },
        { name: "Coconut Macaroons", emoji: "🥥", dietary: ["vegetarian", "gluten-free", "healthy"] },
        { name: "Almond Butter Energy Bites", emoji: "🥜", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Sweet Potato Brownies", emoji: "🍠", dietary: ["vegetarian", "vegan", "gluten-free", "dairy-free", "healthy"] },
        { name: "Acai Bowl", emoji: "🍇", dietary: ["vegetarian", "vegan", "kosher", "halal", "gluten-free", "dairy-free", "healthy", "high-protein"] },
        { name: "Matcha Ice Cream", emoji: "🍵", dietary: ["vegetarian", "gluten-free", "healthy"] }
    ]
};

// App state
let currentCategory = '';
let currentItems = [];
let selectedDish = null;
let isSpinning = false;
let selectedRestrictions = [];
let isViewingResult = false; // Add flag to prevent interference

// DOM elements
const pages = {
    home: document.getElementById('home-page'),
    dietary: document.getElementById('dietary-page'),
    menu: document.getElementById('main-menu'),
    wheel: document.getElementById('wheel-page'),
    result: document.getElementById('result-page')
};

const elements = {
    getStartedBtn: document.getElementById('get-started'),
    dietaryButtons: document.querySelectorAll('.dietary-btn'),
    continueBtn: document.getElementById('continue-to-menu'),
    clearBtn: document.getElementById('clear-selections'),
    categoryButtons: document.querySelectorAll('.category-btn'),
    backButtons: document.querySelectorAll('.back-btn'),
    wheelTitle: document.getElementById('wheel-title'),
    cardDeck: document.getElementById('card-deck'),
    shuffleButton: document.getElementById('spin-btn'),
    dishName: document.getElementById('dish-name'),
    dishEmoji: document.getElementById('dish-emoji'),
    prepTime: document.getElementById('prep-time'),
    cookTime: document.getElementById('cook-time'),
    difficulty: document.getElementById('difficulty'),
    servings: document.getElementById('servings'),
    ingredientsList: document.getElementById('ingredients-list'),
    instructionsList: document.getElementById('instructions-list'),
    googleSearch: document.getElementById('google-search'),
    foodNetwork: document.getElementById('food-network'),
    spinAgain: document.getElementById('spin-again')
};

// Initialize the app
function init() {
    setupEventListeners();
    showPage('home');
}

// Event listeners
function setupEventListeners() {
    // Get Started button
    elements.getStartedBtn.addEventListener('click', () => {
        showPage('dietary');
    });

    // Dietary restriction buttons
    elements.dietaryButtons.forEach(btn => {
        btn.addEventListener('click', (e) => {
            const restriction = e.currentTarget.dataset.restriction;
            
            // Handle "No Restrictions" selection - it should clear all others
            if (restriction === 'none') {
                // Clear all previous selections
                elements.dietaryButtons.forEach(b => b.classList.remove('selected'));
                // Select only the "No Restrictions" button
                e.currentTarget.classList.add('selected');
                selectedRestrictions = ['none'];
            } else {
                // If clicking a specific restriction, remove "No Restrictions" if it was selected
                const noneButton = document.querySelector('.dietary-btn[data-restriction="none"]');
                if (noneButton && noneButton.classList.contains('selected')) {
                    noneButton.classList.remove('selected');
                    selectedRestrictions = [];
                }
                
                // Toggle the clicked restriction
                const isSelected = e.currentTarget.classList.contains('selected');
                if (isSelected) {
                    // Remove from selection
                    e.currentTarget.classList.remove('selected');
                    selectedRestrictions = selectedRestrictions.filter(r => r !== restriction);
                } else {
                    // Add to selection
                    e.currentTarget.classList.add('selected');
                    if (!selectedRestrictions.includes(restriction)) {
                        selectedRestrictions.push(restriction);
                    }
                }
                
                // If no restrictions are selected, automatically select "No Restrictions"
                if (selectedRestrictions.length === 0) {
                    if (noneButton) {
                        noneButton.classList.add('selected');
                        selectedRestrictions = ['none'];
                    }
                }
            }
        });
    });

    // Continue to menu button
    elements.continueBtn.addEventListener('click', () => {
        showPage('menu');
    });

    // Clear selections button
    elements.clearBtn.addEventListener('click', () => {
        // Clear all selections
        elements.dietaryButtons.forEach(btn => btn.classList.remove('selected'));
        // Select "No Restrictions" by default
        const noneButton = document.querySelector('.dietary-btn[data-restriction="none"]');
        if (noneButton) {
            noneButton.classList.add('selected');
        }
        selectedRestrictions = ['none'];
    });

    // Category selection
    elements.categoryButtons.forEach(btn => {
        btn.addEventListener('click', (e) => {
            currentCategory = e.currentTarget.dataset.category;
            setupWheel();
            showPage('wheel');
        });
    });

    // Back buttons
    elements.backButtons.forEach(btn => {
        btn.addEventListener('click', (e) => {
            const currentPage = document.querySelector('.page.active').id;
            
            // Reset result viewing state when leaving result page
            if (currentPage === 'result-page') {
                isViewingResult = false;
                selectedDish = null;
                
                // Clear any lingering timers
                if (window.shuffleTimer) {
                    clearTimeout(window.shuffleTimer);
                    window.shuffleTimer = null;
                }
                if (window.revealTimer) {
                    clearTimeout(window.revealTimer);
                    window.revealTimer = null;
                }
            }
            
            if (currentPage === 'dietary-page') {
                showPage('home');
            } else if (currentPage === 'main-menu') {
                showPage('dietary');
            } else {
                showPage('menu');
            }
        });
    });

    // Spin button
    elements.shuffleButton.addEventListener('click', spinWheel);

    // Recipe buttons
    elements.googleSearch.addEventListener('click', () => {
        if (selectedDish) {
            const query = encodeURIComponent(`${selectedDish.name} recipe`);
            window.open(`https://www.google.com/search?q=${query}`, '_blank');
        }
    });

    // Spin again button
    elements.spinAgain.addEventListener('click', () => {
        // Reset result viewing state
        isViewingResult = false;
        selectedDish = null;
        
        // Clear any lingering timers
        if (window.shuffleTimer) {
            clearTimeout(window.shuffleTimer);
            window.shuffleTimer = null;
        }
        if (window.revealTimer) {
            clearTimeout(window.revealTimer);
            window.revealTimer = null;
        }
        
        showPage('wheel');
        resetCards();
    });
}

// Page navigation
function showPage(pageName) {
    Object.values(pages).forEach(page => page.classList.remove('active'));
    pages[pageName].classList.add('active');
    
    if (pageName === 'wheel') {
        elements.wheelTitle.textContent = `${currentCategory.charAt(0).toUpperCase() + currentCategory.slice(1)} Cards`;
    }
}

// Helper function to filter meals based on dietary restrictions
function filterMealsByDiet(meals, restrictions) {
    if (!restrictions || restrictions.length === 0 || restrictions.includes('none')) {
        return meals;
    }
    
    return meals.filter(meal => {
        // If meal has "none" dietary tag, it's only for people with no restrictions
        if (meal.dietary.includes('none') && restrictions.length > 0 && !restrictions.includes('none')) {
            return false;
        }
        
        // Check if the meal satisfies ALL selected dietary restrictions
        return restrictions.every(restriction => {
            if (restriction === 'none') return meal.dietary.includes('none');
            if (restriction === 'healthy') return meal.dietary.includes('healthy');
            if (restriction === 'high-protein') return meal.dietary.includes('high-protein');
            if (restriction === 'low-carb') return meal.dietary.includes('low-carb');
            if (restriction === 'vegetarian') return meal.dietary.includes('vegetarian') || meal.dietary.includes('vegan');
            if (restriction === 'vegan') return meal.dietary.includes('vegan');
            if (restriction === 'kosher') return meal.dietary.includes('kosher') || meal.dietary.includes('vegan');
            if (restriction === 'halal') return meal.dietary.includes('halal') || meal.dietary.includes('vegan');
            if (restriction === 'gluten-free') return meal.dietary.includes('gluten-free');
            if (restriction === 'dairy-free') return meal.dietary.includes('vegan') || meal.dietary.includes('dairy-free');
            return false;
        });
    });
}

// Card setup and creation
function setupWheel() {
    // Filter meals based on selected dietary restrictions
    const allMeals = mealData[currentCategory];
    currentItems = filterMealsByDiet(allMeals, selectedRestrictions);
    
    // If no meals match the dietary restrictions, show a message or fallback
    if (currentItems.length === 0) {
        alert(`Sorry, no ${currentCategory} options available for your dietary restrictions. Please try a different category or adjust your dietary preferences.`);
        showPage('menu');
        return;
    }
    
    createCards();
    resetCards();
}

function createCards() {
    const cardDeck = elements.cardDeck;
    
    // Clear existing cards completely and reset any timers
    cardDeck.innerHTML = '';
    if (window.shuffleTimer) {
        clearTimeout(window.shuffleTimer);
        window.shuffleTimer = null;
    }
    if (window.revealTimer) {
        clearTimeout(window.revealTimer);
        window.revealTimer = null;
    }
    
    // Reset global state
    isSpinning = false;
    window.retryAttempted = false;
    
    // Create fresh cards for each meal item
    currentItems.forEach((item, index) => {
        const card = document.createElement('div');
        card.className = `meal-card color-${(index % 8) + 1}`;
        card.innerHTML = `
            <span class="emoji">${item.emoji}</span>
            <span class="name">${item.name}</span>
        `;
        
        // Set initial clean styles
        card.style.transition = 'all 0.3s ease';
        card.style.opacity = '1';
        card.style.boxShadow = '0 8px 25px rgba(0, 0, 0, 0.15)';
        card.style.border = '2px solid #fff';
        card.style.animation = 'none'; // Ensure no animations running
        
        // Position cards in a stack with smaller offsets to prevent overflow
        const maxOffset = Math.min(index * 1, 15); // Limit vertical spread to 15px max
        card.style.transform = `translate(-50%, -50%) rotate(${(index - currentItems.length/2) * 1}deg) translateY(${maxOffset}px)`;
        card.style.zIndex = currentItems.length - index;
        
        cardDeck.appendChild(card);
    });
    
    // Force reflow to ensure all cards are properly rendered
    cardDeck.offsetHeight;
}

function resetCards() {
    // Clear any running timers
    if (window.shuffleTimer) {
        clearTimeout(window.shuffleTimer);
        window.shuffleTimer = null;
    }
    if (window.revealTimer) {
        clearTimeout(window.revealTimer);
        window.revealTimer = null;
    }
    
    const cards = elements.cardDeck.querySelectorAll('.meal-card');
    cards.forEach((card, index) => {
        // Clear all classes and animations
        card.classList.remove('shuffling', 'selected', 'revealing');
        
        // Force stop any ongoing animations
        card.style.animation = 'none';
        
        // Reset all inline styles that might have been applied
        card.style.transition = 'all 0.3s ease';
        card.style.opacity = '1';
        card.style.boxShadow = '0 8px 25px rgba(0, 0, 0, 0.15)';
        card.style.border = '2px solid #fff';
        
        // Reset to original stacked position with limited vertical spread
        const maxOffset = Math.min(index * 1, 15); // Same limit as createCards
        card.style.transform = `translate(-50%, -50%) rotate(${(index - currentItems.length/2) * 1}deg) translateY(${maxOffset}px)`;
        card.style.zIndex = currentItems.length - index;
        
        // Force reflow to ensure styles are applied
        card.offsetHeight;
    });
    
    // Reset global state
    isSpinning = false;
    window.retryAttempted = false;
    
    // Reset button state
    if (elements.shuffleButton) {
        elements.shuffleButton.disabled = false;
        elements.shuffleButton.textContent = 'SHUFFLE!';
    }
}

// Card shuffling logic
function spinWheel() {
    // Prevent spinning if already spinning or viewing result
    if (isSpinning || isViewingResult) return;
    
    isSpinning = true;
    elements.shuffleButton.disabled = true;
    elements.shuffleButton.textContent = 'SHUFFLING...';

    const cards = elements.cardDeck.querySelectorAll('.meal-card');
    let currentRevealIndex = 0;
    let revealCount = 0;
    const totalReveals = 3 + Math.floor(Math.random() * 2); // 3-4 reveals (reduced from 4-6)
    let revealTimer = null;
    
    // Clear any existing timers
    if (window.shuffleTimer) {
        clearTimeout(window.shuffleTimer);
    }
    if (window.revealTimer) {
        clearTimeout(window.revealTimer);
    }
    
    // Phase 1: Spread cards out in a fan pattern (faster)
    cards.forEach((card, index) => {
        card.classList.remove('revealing', 'selected');
        card.classList.add('shuffling');
        
        // Spread cards in a fan pattern with faster timing
        setTimeout(() => {
            const angle = (index - currentItems.length/2) * 15; // Spread in fan
            const distance = 80 + (index % 3) * 20; // Varying distances
            const x = Math.cos(angle * Math.PI / 180) * distance;
            const y = Math.sin(angle * Math.PI / 180) * distance;
            
            card.style.transition = 'all 0.3s ease-out'; // Slightly faster transition
            card.style.transform = `translate(${-50 + x}%, ${-50 + y}%) rotate(${angle}deg)`;
            card.style.zIndex = index + 10;
        }, index * 35); // Faster spread (reduced from 50ms)
    });
    
    // Phase 2: Start the suspenseful reveal cycle faster
    window.shuffleTimer = setTimeout(() => {
        revealNextCard();
    }, 700); // Start sooner (reduced from 1000ms)
    
    function revealNextCard() {
        // Safety check - prevent infinite loops
        if (revealCount >= totalReveals) {
            selectFinalCard();
            return;
        }
        
        // Remove previous highlights
        cards.forEach(card => card.classList.remove('revealing'));
        
        // Highlight current card with pulsing effect
        const currentCard = cards[currentRevealIndex];
        if (!currentCard) {
            // Safety fallback if card doesn't exist
            selectFinalCard();
            return;
        }
        
        currentCard.classList.add('revealing');
        
        // Move to center briefly to show the option (faster)
        currentCard.style.transition = 'all 0.25s ease-out'; // Faster transition
        currentCard.style.transform = 'translate(-50%, -50%) scale(1.2) rotate(0deg)';
        currentCard.style.zIndex = 100;
        currentCard.style.boxShadow = '0 0 30px rgba(255, 255, 255, 0.8)';
        
        // Return to fan position after brief highlight (faster)
        setTimeout(() => {
            if (currentCard && currentCard.parentNode) { // Safety check
                const angle = (currentRevealIndex - currentItems.length/2) * 15;
                const distance = 80 + (currentRevealIndex % 3) * 20;
                const x = Math.cos(angle * Math.PI / 180) * distance;
                const y = Math.sin(angle * Math.PI / 180) * distance;
                
                currentCard.style.transition = 'all 0.25s ease-in'; // Faster return
                currentCard.style.transform = `translate(${-50 + x}%, ${-50 + y}%) rotate(${angle}deg)`;
                currentCard.style.zIndex = currentRevealIndex + 10;
                currentCard.style.boxShadow = '0 8px 25px rgba(0, 0, 0, 0.15)';
            }
        }, 300); // Faster return (reduced from 400ms)
        
        // Move to next card
        currentRevealIndex = (currentRevealIndex + 1) % currentItems.length;
        revealCount++;
        
        // Schedule next reveal or final selection (faster)
        if (revealCount < totalReveals) {
            window.revealTimer = setTimeout(revealNextCard, 550); // Faster reveals (reduced from 700ms)
        } else {
            window.revealTimer = setTimeout(selectFinalCard, 550);
        }
    }
    
    function selectFinalCard() {
        // Clear any remaining timers
        if (window.revealTimer) {
            clearTimeout(window.revealTimer);
        }
        
        // Clear all revealing states
        cards.forEach(card => {
            if (card && card.parentNode) { // Safety check
                card.classList.remove('revealing', 'shuffling');
            }
        });
        
        // Select the final card (random)
        const finalIndex = Math.floor(Math.random() * currentItems.length);
        const finalCard = cards[finalIndex];
        
        if (!finalCard) {
            // Safety fallback - reset and try again
            console.error('Final card not found, resetting...');
            resetShuffle();
            return;
        }
        
        // Store the selected dish
        selectedDish = currentItems[finalIndex];
        
        // Dramatic final reveal
        elements.shuffleButton.textContent = 'REVEALING...';
        
        // Move all other cards away (faster)
        cards.forEach((card, index) => {
            if (card && card.parentNode && index !== finalIndex) {
                card.style.transition = 'all 0.5s ease-out'; // Faster exit
                card.style.transform = 'translate(-50%, -50%) scale(0.1) rotate(720deg)';
                card.style.opacity = '0.1';
            }
        });
        
        // Bring final card to center with drama (faster)
        setTimeout(() => {
            if (finalCard && finalCard.parentNode) { // Safety check
                finalCard.style.transition = 'all 0.6s cubic-bezier(0.68, -0.55, 0.265, 1.55)'; // Faster final reveal
                finalCard.style.transform = 'translate(-50%, -50%) scale(1.4) rotate(0deg)';
                finalCard.style.zIndex = 200;
                finalCard.classList.add('selected');
                finalCard.style.boxShadow = '0 0 50px rgba(255, 107, 107, 0.8)';
                
                // Show result after animation completes (faster)
                setTimeout(() => {
                    showResult();
                }, 900); // Faster transition to result (reduced from 1200ms)
            } else {
                // Safety fallback
                console.error('Final card lost during animation, resetting...');
                resetShuffle();
            }
        }, 250); // Start final reveal sooner (reduced from 300ms)
    }
    
    // Safety function to reset if something goes wrong
    function resetShuffle() {
        // Clear all timers
        if (window.shuffleTimer) clearTimeout(window.shuffleTimer);
        if (window.revealTimer) clearTimeout(window.revealTimer);
        
        // Reset state
        isSpinning = false;
        elements.shuffleButton.disabled = false;
        elements.shuffleButton.textContent = 'SHUFFLE!';
        
        // Reset cards
        resetCards();
        
        // Auto-retry once
        if (!window.retryAttempted) {
            window.retryAttempted = true;
            setTimeout(() => {
                window.retryAttempted = false;
                spinWheel();
            }, 500);
        }
    }
    
    // Set a maximum time limit for the entire shuffle process (faster fail-safe)
    setTimeout(() => {
        if (isSpinning) {
            console.log('Shuffle timeout reached, forcing completion...');
            selectFinalCard();
        }
    }, 5000); // 5 second maximum (reduced from 8 seconds)
}

// Show result page
function showResult() {
    // Lock the result state to prevent interference
    isViewingResult = true;
    
    // Absolutely ensure no timers are running
    if (window.shuffleTimer) {
        clearTimeout(window.shuffleTimer);
        window.shuffleTimer = null;
    }
    if (window.revealTimer) {
        clearTimeout(window.revealTimer);
        window.revealTimer = null;
    }
    
    // Stop any spinning state
    isSpinning = false;
    
    const recipe = recipeDatabase[selectedDish.name];
    
    // Basic dish info
    elements.dishName.textContent = selectedDish.name;
    elements.dishEmoji.textContent = selectedDish.emoji;
    
    // Check if recipe exists in database
    if (recipe) {
        // Recipe metadata
        elements.prepTime.textContent = recipe.prepTime;
        elements.cookTime.textContent = recipe.cookTime;
        elements.difficulty.textContent = recipe.difficulty;
        elements.servings.textContent = recipe.servings;
        
        // Populate ingredients list
        elements.ingredientsList.innerHTML = '';
        recipe.ingredients.forEach(ingredient => {
            const li = document.createElement('li');
            li.textContent = ingredient;
            elements.ingredientsList.appendChild(li);
        });
        
        // Populate instructions list
        elements.instructionsList.innerHTML = '';
        recipe.instructions.forEach(instruction => {
            const li = document.createElement('li');
            li.textContent = instruction;
            elements.instructionsList.appendChild(li);
        });
    } else {
        // Fallback for missing recipes
        elements.prepTime.textContent = "Varies";
        elements.cookTime.textContent = "Varies";
        elements.difficulty.textContent = "Easy";
        elements.servings.textContent = "2-4";
        
        // Generic ingredients message
        elements.ingredientsList.innerHTML = '<li>Check your favorite recipe site for ingredients</li>';
        
        // Generic instructions message
        elements.instructionsList.innerHTML = `
            <li>Search for "${selectedDish.name}" recipe online</li>
            <li>Follow the cooking instructions from your preferred recipe source</li>
            <li>Enjoy your delicious ${selectedDish.name}!</li>
        `;
    }
    
    showPage('result');
}

// Initialize app when DOM is loaded
document.addEventListener('DOMContentLoaded', init); 