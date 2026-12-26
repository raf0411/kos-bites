//
//  FavoritesView.swift
//  KosBites
//
//  Created by Raissa Raffi Darmawan on 26/12/26.
//

import SwiftUI

struct FavoritesView: View {
    let columns = [
        GridItem(.flexible(), spacing: 16)
    ]
    @Binding var recipes: [Recipe]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground
                    .ignoresSafeArea()
                
                VStack {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 32) {
                            ForEach($recipes.filter { $0.wrappedValue.isFavorite } ) { recipe in
                                RecipeCard(recipe: recipe)
                            }
                        }
                    }
                }
                .navigationBarBackButtonHidden(true)
                .padding(16)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        BackButton()
                    }
                    .sharedBackgroundVisibility(.hidden)
                }
                .toolbar {
                    ToolbarItem(placement: .title) {
                        Text("Saves")
                            .font(AppFonts.body(24))
                            .fixedSize(horizontal: true, vertical: false)
                            .foregroundStyle(.appYellow2)
                    }
                    .sharedBackgroundVisibility(.hidden)
                }
                .padding(.top, 48)
            }
        }
    }
}
