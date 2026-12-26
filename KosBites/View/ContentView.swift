import SwiftUI
import Playgrounds

struct ContentView: View {
    let columns = [
        GridItem(.flexible(), spacing: 16)
    ]
    
    @State var recipes: [Recipe] = [
        Recipe(name: "Cowboy Soup", description: "This cowboy soup with beef, lots of vegetables, and a tomato base, is a hearty stick-to-your-ribs kind of meal. Leftovers are even better the next day and it freezes well, too.", category: .mainCourse,rating: 4.8, ingredients: [
            "1 pound ground beef",
            "1 onion, chopped",
            "1 large green bell pepper, chopped",
            "4 cups beef broth",
            "1 (14.5 ounce) can Mexican-flavored diced tomatoes, undrained",
            "1 (15.5 ounce) can pinto beans, undrained",
            "1 (15.25 ounce) can corn, drained",
            "1 large baking potato, peeled and cubed",
            "1 tablespoon chili powder",
            "1 tablespoon Worcestershire sauce",
            "1 teaspoon paprika",
            "1/2 teaspoon ground cumin",
            "salt and freshly ground black pepper to taste"
        ], isFavorite: true, photos: ["cowboy-soup-1", "cowboy-soup-2"], prepTime: 10, cookTime: 45, servings: 6, directions: ["Heat a large stock pot over medium-high heat. Add ground beef and onions. Cook, breaking up beef with a spatula, until onions have softened and beef is no longer pink, about 5 minutes. Drain excess grease.", "Add green pepper, beef broth, tomatoes, beans, corn, potato, chili powder, Worcestershire sauce, paprika, and cumin. Bring to a boil; reduce heat and simmer for 40 minutes. Season with salt and pepper. Ladle into bowls and serve."], nutrition: Nutrition(calories: 405, fat: 15, carbs: 39, protein: 30)),
        Recipe(
            name: "Peanut Butter Cup Moonshine",
            description: "This peanut butter cup moonshine tastes like your favorite chocolate-peanut butter candy with a grown-up kick. Creamy peanut butter, chocolate syrup, and sweetened condensed milk give this homemade liqueur its rich, dessert-like flavor. Ready in just 10 minutes, this big-batch recipe is perfect for bottling up and gifting over the holidays. Serve over ice or blend with ice cream for a boozy milkshake.",
            category: .drink,
            rating: 5.0,
            ingredients: [
                "1 1/2 cup whipping cream",
                "1 1/2 cup whole milk",
                "1 1/2 cup chocolate syrup",
                "1 1/2 cup creamy peanut butter",
                "1 (14-ounce) can sweetened condensed milk",
                "2 teaspoon vanilla",
                "1/4 teaspoon salt",
                "1 (750-milliliter) bottle vodka",
                "1 (750-milliliter) bottle 151 proof grain alcohol"
            ],
            isFavorite: false,
            photos: ["moonshine-1"],
            prepTime: 10,
            cookTime: 0,
            servings: 50,
            directions: [
                "Combine cream, milk, chocolate syrup, peanut butter, sweetened condensed milk, vanilla, and salt in a very large bowl. Whisk until smooth.",
                "Whisk in vodka and grain alcohol until incorporated.",
                "Pour into four clean 750-milliliter bottles with lids and store in the refrigerator for up to 3 weeks. Shake well before serving."
            ],
            nutrition: Nutrition(
                calories: 169,
                fat: 8,
                carbs: 14,
                protein: 3
            )
        ),
        Recipe(
            name: "Whipped Cottage Cheese Chocolate Mousse",
            description: "This whipped chocolate mousse is rich with dark chocolate and cocoa powder, and perfectly sweetened with maple syrup. You'd never guess it starts with cottage cheese, which blends into a silky-smooth base before you fold in the vanilla whipped cream. Serve it chilled with mixed berries and a dollop of whipped cream.",
            category: .dessert,
            rating: 0.0,
            ingredients: [
                "3 ounces dark chocolate, cut into small pieces",
                "1 cup full-fat small-curd cottage cheese",
                "1/4 cup maple syrup",
                "2 tablespoons Dutch-process cocoa powder",
                "1 cup whipping cream",
                "1 teaspoon vanilla extract",
                "Mixed berries, for serving"
            ],
            isFavorite: false,
            photos: ["chocolate-mousse-1"],
            prepTime: 10,
            cookTime: 0,
            servings: 2,
            directions: [
                "Place chocolate in a small microwave-safe bowl. Microwave in 30-second intervals, stirring after each, until melted and smooth. Let cool until just warm.",
                "Combine cottage cheese, maple syrup, and cocoa powder in a blender. Cover and blend until smooth, scraping down the sides as needed. Add melted chocolate and blend until combined.",
                "Combine cream and vanilla in a large bowl. Beat with an electric mixer until medium peaks form. Reserve half of the whipped cream for serving; cover and refrigerate.",
                "Gently fold the cottage cheese mixture into the remaining whipped cream until no streaks remain.",
                "Divide mousse among serving dishes. Cover and refrigerate for at least 1 hour.",
                "Serve with berries and reserved whipped cream, whisking the cream briefly, if needed."
            ],
            nutrition: Nutrition(
                calories: 908,
                fat: 62,
                carbs: 71,
                protein: 19
            )
        ),
        Recipe(
                name: "Crispy Garlic Parmesan Roasted Potatoes",
                description: "These golden, crispy oven-roasted potatoes are tossed with fresh garlic, grated Parmesan, and Italian herbs. Fluffy on the inside and irresistibly crunchy on the outside, they make the ultimate side dish for almost any dinner.",
                category: .sideDish,
                rating: 4.9,
                ingredients: [
                    "2 pounds baby Yukon Gold potatoes, halved",
                    "3 tablespoons olive oil",
                    "4 cloves garlic, minced",
                    "1/2 cup freshly grated Parmesan cheese",
                    "1 teaspoon dried Italian seasoning",
                    "1/2 teaspoon paprika",
                    "1/2 teaspoon salt",
                    "1/4 teaspoon freshly ground black pepper",
                    "2 tablespoons fresh parsley, chopped"
                ],
                isFavorite: true,
                photos: ["garlic-potatoes-1"],
                prepTime: 10,
                cookTime: 35,
                servings: 4,
                directions: [
                    "Preheat oven to 400°F (200°C) and line a large baking sheet with parchment paper.",
                    "In a large bowl, toss the halved potatoes with olive oil, minced garlic, Parmesan cheese, Italian seasoning, paprika, salt, and pepper until evenly coated.",
                    "Spread the potatoes in a single layer, cut-side down, on the prepared baking sheet.",
                    "Roast for 30 to 35 minutes until golden brown and crisp on the outside, and tender when pierced with a fork.",
                    "Garnish with fresh chopped parsley and serve immediately."
                ],
                nutrition: Nutrition(
                    calories: 285,
                    fat: 14,
                    carbs: 34,
                    protein: 7
                )
            ),
            Recipe(
                name: "One-Pan Lemon Garlic Butter Salmon",
                description: "Flaky salmon fillets seared to perfection and basted in a rich, zesty lemon garlic butter sauce. Ready in just 20 minutes, this restaurant-quality dish is ideal for busy weeknights.",
                category: .mainCourse,
                rating: 4.7,
                ingredients: [
                    "4 (6-ounce) salmon fillets",
                    "2 tablespoons olive oil",
                    "3 tablespoons unsalted butter",
                    "4 cloves garlic, minced",
                    "1 large lemon, juiced and zested",
                    "1 teaspoon dried thyme",
                    "salt and freshly ground black pepper to taste",
                    "1 tablespoon fresh dill, chopped"
                ],
                isFavorite: false,
                photos: ["lemon-salmon-1"],
                prepTime: 5,
                cookTime: 15,
                servings: 4,
                directions: [
                    "Pat salmon fillets dry with paper towels and season generously with salt, pepper, and thyme.",
                    "Heat olive oil in a large skillet over medium-high heat. Place salmon skin-side up and cook for 4 to 5 minutes until a golden crust forms.",
                    "Flip the salmon, reduce heat to medium, and add butter and minced garlic to the pan.",
                    "Once the butter melts, squeeze in the lemon juice and add the zest. Spoon the melted garlic butter continuously over the salmon for another 3 to 4 minutes until cooked through.",
                    "Garnish with fresh dill and serve warm."
                ],
                nutrition: Nutrition(
                    calories: 440,
                    fat: 30,
                    carbs: 2,
                    protein: 38
                )
            ),
            Recipe(
                name: "Loaded Avocado Toast with Poached Egg",
                description: "Creamy smashed avocado on crusty sourdough bread topped with a perfectly runny poached egg, cherry tomatoes, and a kick of red pepper flakes. A fast, nourishing breakfast to jumpstart your morning.",
                category: .breakfast,
                rating: 4.6,
                ingredients: [
                    "2 thick slices sourdough bread, toasted",
                    "1 ripe avocado, pitted and peeled",
                    "1 tablespoon fresh lemon juice",
                    "2 large eggs",
                    "1/4 cup cherry tomatoes, halved",
                    "1/4 teaspoon red pepper flakes",
                    "flaky sea salt and black pepper to taste"
                ],
                isFavorite: true,
                photos: ["avocado-toast-1"],
                prepTime: 5,
                cookTime: 5,
                servings: 2,
                directions: [
                    "In a small bowl, mash the avocado with lemon juice, salt, and black pepper until slightly chunky.",
                    "Bring a small saucepan of water to a gentle simmer. Crack each egg into a small ramekin and gently slide into the water. Poach for 3 minutes until whites are set and yolks remain runny.",
                    "Spread the mashed avocado evenly over the toasted sourdough slices.",
                    "Remove eggs with a slotted spoon, pat dry lightly, and place one on each slice of toast.",
                    "Top with halved cherry tomatoes, red pepper flakes, and a pinch of flaky sea salt."
                ],
                nutrition: Nutrition(
                    calories: 320,
                    fat: 19,
                    carbs: 28,
                    protein: 11
                )
            ),
            Recipe(
                name: "Classic Bruschetta al Pomodoro",
                description: "Crisp toasted baguette slices rubbed with fresh garlic and piled high with a vibrant mixture of ripe tomatoes, fresh basil, balsamic glaze, and extra-virgin olive oil. A crowd-pleasing Italian starter.",
                category: .appetizer,
                rating: 4.5,
                ingredients: [
                    "1 French baguette, sliced diagonally into 1/2-inch pieces",
                    "4 Roma tomatoes, seeded and finely diced",
                    "1/3 cup fresh basil leaves, thinly sliced",
                    "3 cloves garlic (2 minced, 1 halved)",
                    "3 tablespoons extra-virgin olive oil, divided",
                    "1 tablespoon balsamic glaze",
                    "salt and freshly ground black pepper to taste"
                ],
                isFavorite: false,
                photos: ["bruschetta-1"],
                prepTime: 15,
                cookTime: 8,
                servings: 6,
                directions: [
                    "Preheat oven to 400°F (200°C). Arrange baguette slices on a baking sheet and brush lightly with 2 tablespoons of olive oil.",
                    "Bake for 6 to 8 minutes until lightly toasted around the edges. Immediately rub the warm surfaces with the halved garlic clove.",
                    "In a medium bowl, combine diced tomatoes, minced garlic, basil, remaining 1 tablespoon olive oil, salt, and pepper.",
                    "Spoon the tomato mixture onto the toasted baguette slices right before serving.",
                    "Drizzle with balsamic glaze and serve immediately."
                ],
                nutrition: Nutrition(
                    calories: 210,
                    fat: 8,
                    carbs: 29,
                    protein: 6
                )
            )
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color("AppBackground")
                    .ignoresSafeArea()
                
                VStack {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 32) {
                            ForEach($recipes) { recipe in
                                RecipeCard(recipe: recipe)
                            }
                        }
                    }
                }
                .padding(16)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Text("KosBites")
                            .font(AppFonts.body(24))
                            .fixedSize(horizontal: true, vertical: false)
                            .foregroundStyle(.appYellow2)
                    }
                    .sharedBackgroundVisibility(.hidden)
                    
                    ToolbarItem(placement: .primaryAction) {
                        FavoriteNavigationLink(recipes: $recipes)
                    }
                    .sharedBackgroundVisibility(.hidden)
                }
                .padding(.top, 48)
            }
        }
        .font(.custom("PressStart2P-Regular", size: 12))
    }
}

#Preview {
    ContentView()
}
