//
//  RecipeDetailView.swift
//  KosBites
//
//  Created by Raissa Raffi Darmawan on 25/12/26.
//

import SwiftUI

struct RecipeDetailView: View {
    @Binding var recipe: Recipe
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground
                    .ignoresSafeArea()
                
                VStack {
                    
                }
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

#Preview {
    RecipeDetailView(recipe: .constant(recipes[0]))
}
