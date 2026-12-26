//
//  RecipeCard.swift
//  KosBites
//
//  Created by Raissa Raffi Darmawan on 26/12/26.
//

import SwiftUI

struct CardPressScaleStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .background {
                Rectangle()
                    .fill(.appYellow1)
                    .strokeBorder(.appBrown1, lineWidth: 6)
                    .frame(maxWidth: .infinity, minHeight: 100)
            }
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct RecipeCard: View {
    @Binding var recipe: Recipe
    
    var body: some View {
        NavigationLink(destination: RecipeDetailView(recipe: $recipe)) {
            HStack(spacing: 16) {
                Image(recipe.photos.randomElement() ?? "missing-picture")
                    .resizable()
                    .scaledToFit()
                    .overlay(
                        Rectangle()
                            .stroke(.appBrown1, lineWidth: 4)
                    )
                    .frame(minWidth: 100, maxHeight: 70)
                
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text(recipe.name)
                                .font(.custom("PressStart2P-Regular", size: 16))
                                .foregroundStyle(.white)
                                .lineLimit(2)
                                .minimumScaleFactor(0.5)
                            
                            Spacer()
                            
                            Image(recipe.isFavorite ? "HeartFull" : "HeartEmpty")
                                .resizable()
                                .interpolation(.none)
                                .antialiased(false)
                                .scaledToFit()
                                .frame(width: 32, height: 32)
                        }
                        
                        Rectangle()
                            .fill(.appYellow2)
                            .frame(width: 120, height: 20)
                            .overlay {
                                Text(recipe.category.rawValue)
                                    .font(.custom("PressStart2P-Regular", size: 8))
                                    .foregroundStyle(.white)
                            }
                    }
                    
                    HStack {
                        HStack {
                            Image(systemName: "alarm.fill")
                                .font(.headline)
                                .foregroundStyle(.appBrown2)
                            Text("\(recipe.prepTime + recipe.cookTime)m")
                                .font(.custom("PressStart2P-Regular", size: 10))
                                .foregroundStyle(.white)
                                .lineLimit(1)
                                .minimumScaleFactor(0.5)
                            
                            Spacer()
                            
                            Image(systemName: "pizza.slice.fill")
                                .font(.headline)
                                .foregroundStyle(.appBrown2)
                            Text("\(recipe.nutrition.calories) kkal")
                                .font(.custom("PressStart2P-Regular", size: 10))
                                .foregroundStyle(.white)
                                .lineLimit(2)
                                .minimumScaleFactor(0.5)
                            
                            Spacer()
                            
                            Image(systemName: "person.3.fill")
                                .font(.headline)
                                .foregroundStyle(.appBrown2)
                            Text("\(recipe.servings)")
                                .font(.custom("PressStart2P-Regular", size: 10))
                                .foregroundStyle(.white)
                                .lineLimit(1)
                                .minimumScaleFactor(0.5)
                        }
                    }
                }
            }
            .padding(.vertical, 8)
        }
        .buttonStyle(CardPressScaleStyle())
    }
}

#Preview {
    VStack {
        RecipeCard(recipe: .constant(recipes[0]))
    }
    .padding()
}
