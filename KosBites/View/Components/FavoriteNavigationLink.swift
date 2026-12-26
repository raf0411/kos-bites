//
//  FavoriteNavigationLink.swift
//  KosBites
//
//  Created by Raissa Raffi Darmawan on 26/12/26.
//

import SwiftUI

struct PressScaleStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .background {
                Rectangle()
                    .stroke(.appBrown1, lineWidth: 10)
                    .fill(.appYellow1)
                    .frame(width: 60, height: 60)
            }
            .scaleEffect(configuration.isPressed ? 0.8 : 1.0)
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }
}

struct FavoriteNavigationLink: View {
    @Binding var recipes: [Recipe]
    
    var body: some View {
        NavigationLink(destination: FavoritesView(recipes: $recipes)){
            Image("HeartFull")
                .resizable()
                .interpolation(.none)
                .antialiased(false)
                .scaledToFit()
                .frame(width: 48, height: 48)
        }
        .buttonStyle(PressScaleStyle())
    }
}
