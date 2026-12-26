//
//  StepsButton.swift
//  KosBites
//
//  Created by Raissa Raffi Darmawan on 26/12/26.
//

import SwiftUI

struct StepsButton: View {
    let onPressed: () -> Void

    var body: some View {
        Button {
            onPressed()
        } label: {
            Image(systemName: "questionmark")
                .font(.title)
                .foregroundStyle(.appBrown2)
        }
        .buttonStyle(PressScaleStyle())
    }
}

#Preview {
    StepsButton(onPressed: {})
}
