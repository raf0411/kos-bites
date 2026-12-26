//
//  RecipeDetailView.swift
//  KosBites
//
//  Created by Raissa Raffi Darmawan on 25/12/26.
//

import SwiftUI

struct RecipeDetailView: View {
    @State var showPopup: Bool = false
    @Binding var recipe: Recipe
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground
                    .ignoresSafeArea()
                
                if showPopup {
                    Color.black.opacity(0.5)
                        .ignoresSafeArea()
                        .onTapGesture {
                            showPopup = false
                        }
                    
                    ScrollView {
                        VStack(alignment: .leading, spacing: 24) {
                            Text("Directions")
                                .font(.custom("PressStart2P-Regular", size: 16))
                                .foregroundStyle(.appBrown2)
                            
                            ForEach(Array(zip(recipe.directions.indices, recipe.directions)), id: \.1) { index, direction in
                                VStack(alignment: .leading, spacing: 16) {
                                    Text("Step \(index+1)")
                                        .font(.custom("PressStart2P-Regular", size: 14))
                                        .foregroundStyle(.appBrown2)
                                    Text(direction)
                                        .font(.custom("PressStart2P-Regular", size: 10))
                                        .lineHeight(.exact(points: 20))
                                        .foregroundStyle(.white)
                                }
                            }
                        }
                        .navigationBarBackButtonHidden(true)
                        .padding(24)
                        .background {
                            Rectangle()
                                .stroke(.appBrown1, lineWidth: 6)
                                .fill(.appYellow1)
                        }
                        .shadow(radius: 10)
                        .padding(.horizontal, 40)
                        .toolbar {
                            ToolbarItem(placement: .topBarTrailing) {
                                Button(action: {
                                    showPopup = false
                                }, label: {
                                    Image(systemName: "xmark")
                                        .foregroundStyle(.appOrange)
                                        .font(.title)
                                })
                            }
                            .sharedBackgroundVisibility(.hidden)
                        }
                    }
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 32) {
                            Image(recipe.photos.randomElement() ?? "missing-picture")
                                .resizable()
                                .scaledToFit()
                                .overlay(
                                    Rectangle()
                                        .stroke(.appBrown1, lineWidth: 12)
                                )
                                .frame(maxWidth: .infinity, minHeight: 100)
                            
                            HStack {
                                HStack {
                                    Image(systemName: "timer")
                                        .font(.title)
                                        .foregroundStyle(.appBrown2)
                                    
                                    Text("\(recipe.prepTime + recipe.cookTime)m")
                                        .font(.custom("PressStart2P-Regular", size: 14))
                                        .lineLimit(2)
                                        .minimumScaleFactor(0.5)
                                        .foregroundStyle(.white)
                                }
                                
                                Spacer()
                                
                                HStack {
                                    Image(systemName: "pizza.slice")
                                        .font(.title)
                                        .foregroundStyle(.appBrown2)
                                    
                                    Text("\(recipe.nutrition.calories) kkal")
                                        .font(.custom("PressStart2P-Regular", size: 14))
                                        .lineLimit(2)
                                        .minimumScaleFactor(0.5)
                                        .foregroundStyle(.white)
                                }
                                
                                Spacer()
                                
                                HStack {
                                    Image(systemName: "person.3")
                                        .font(.title)
                                        .foregroundStyle(.appBrown2)
                                    
                                    Text("\(recipe.servings)")
                                        .font(.custom("PressStart2P-Regular", size: 14))
                                        .foregroundStyle(.white)
                                }
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 24)
                            .background {
                                Rectangle()
                                    .stroke(.appBrown1, lineWidth: 8)
                                    .fill(.appYellow1)
                            }
                            
                            VStack(alignment: .leading, spacing: 20) {
                                HStack(spacing: 12) {
                                    Text(recipe.name)
                                        .font(.custom("PressStart2P-Regular", size: 20))
                                        .foregroundStyle(.white)
                                        .lineLimit(2)
                                        .minimumScaleFactor(0.5)
                                    Spacer()
                                    StepsButton(onPressed: {
                                        showPopup = true
                                    })
                                }
                                
                                Text(recipe.description)
                                    .font(.custom("PressStart2P-Regular", size: 11))
                                    .multilineTextAlignment(.leading)
                                    .lineHeight(.exact(points: 16))
                                    .foregroundStyle(.white)
                            }
                            
                            VStack(alignment: .leading, spacing: 20) {
                                Text("Ingredients")
                                    .font(.custom("PressStart2P-Regular", size: 18))
                                    .foregroundStyle(.white)
                                    .lineLimit(2)
                                    .minimumScaleFactor(0.5)
                                
                                VStack(alignment: .leading, spacing: 12) {
                                    ForEach(recipe.ingredients, id: \.self) { ingredient in
                                        HStack {
                                            Rectangle()
                                                .fill(.appYellow1)
                                                .stroke(.appBrown1, lineWidth: 4)
                                                .frame(width: 20, height: 20)

                                            Text(ingredient)
                                                .font(.custom("PressStart2P-Regular", size: 8))
                                                .foregroundStyle(.white)
                                                .lineLimit(2)
                                                .minimumScaleFactor(0.5)
                                        }
                                    }
                                }
                            }
                            
                            VStack(alignment: .leading, spacing: 20) {
                                Text("Nutrition Facts (per serving)")
                                    .font(.custom("PressStart2P-Regular", size: 18))
                                    .foregroundStyle(.white)
                                    .lineLimit(2)
                                    .minimumScaleFactor(0.5)
                                
                                HStack(spacing: 24) {
                                    NutritionFactsCard(value: recipe.nutrition.calories, measurement: "kkal", label: "calories")
                                    
                                    NutritionFactsCard(value: recipe.nutrition.fat, measurement: "g", label: "fat")
                                }
                                
                                HStack(spacing: 32) {
                                    NutritionFactsCard(value: recipe.nutrition.carbs, measurement: "g", label: "carbs")
                                    
                                    NutritionFactsCard(value: recipe.nutrition.protein, measurement: "g", label: "protein")
                                }
                            }
                            
                        }
                        .padding(24)
                        .navigationBarBackButtonHidden(true)
                        .toolbar {
                            ToolbarItem(placement: .topBarLeading) {
                                BackButton()
                            }
                            .sharedBackgroundVisibility(.hidden)
                        }
                        .toolbar {
                            ToolbarItem(placement: .title) {
                                Text(recipe.name)
                                    .font(.custom("PressStart2P-Regular", size: 16))
                                    .lineLimit(2)
                                    .minimumScaleFactor(0.5)
                                    .foregroundStyle(.appYellow2)
                                    .multilineTextAlignment(.center)
                            }
                            .sharedBackgroundVisibility(.hidden)
                        }
                        .toolbar {
                            ToolbarItem(placement: .topBarTrailing) {
                                FavoriteButton(
                                    onPressed: {
                                        recipe.isFavorite.toggle()
                                    }, isFavorite: recipe.isFavorite
                                )
                            }
                            .sharedBackgroundVisibility(.hidden)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    RecipeDetailView(recipe: .constant(recipes[0]))
}
