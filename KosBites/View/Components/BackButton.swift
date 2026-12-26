//
//  BackButton.swift
//  KosBites
//
//  Created by Raissa Raffi Darmawan on 26/12/26.
//

import SwiftUI

struct BackButton: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        Button {
            dismiss()
        } label: {
            Image(systemName: "arrow.backward")
                .resizable()
                .interpolation(.none)
                .antialiased(false)
                .scaledToFit()
                .frame(width: 32, height: 32)
                .foregroundStyle(.appBrown2)
        }
        .buttonStyle(PressScaleStyle())
    }
}

#Preview {
    BackButton()
}
