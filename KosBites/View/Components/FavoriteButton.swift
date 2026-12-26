//
//  FavoriteButton.swift
//  KosBites
//
//  Created by Raissa Raffi Darmawan on 26/12/26.
//

import SwiftUI

struct FavoriteButton: View {
    let onPressed: () -> Void
    let isFavorite: Bool
    
    var body: some View {
        Button {
            onPressed()
        } label: {
            Image(isFavorite ? "HeartFull" : "HeartEmpty")
                .resizable()
                .interpolation(.none)
                .antialiased(false)
                .frame(width: 48, height: 48)
        }
        .buttonStyle(PressScaleStyle())
    }
}

#Preview {
    FavoriteButton(
        onPressed: {}, isFavorite: false
    )
}
