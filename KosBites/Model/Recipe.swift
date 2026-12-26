import Foundation

enum Category: String {
    case dessert = "Dessert"
    case mainCourse = "Main Course"
    case drink = "Drink"
    case sideDish = "Side Dish"
    case breakfast = "Breakfast"
    case appetizer = "Appetizer"
}

struct Recipe: Identifiable, Hashable {
    let id: UUID = UUID()
    var name: String
    let description: String
    let category: Category
    let rating: Double
    let ingredients: [String]
    var isFavorite: Bool
    let photos: [String]
    let prepTime: Int // in minutes
    let cookTime: Int // in minutes
    let servings: Int
    let directions: [String]
    let nutrition: Nutrition
}
