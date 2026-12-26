//
//  NutritionFactsCard.swift
//  KosBites
//
//  Created by Raissa Raffi Darmawan on 26/12/26.
//

import SwiftUI

struct NutritionFactsCard: View {
    let value: Int
    let measurement: String
    let label: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("\(value) \(measurement)")
                .font(.custom("PressStart2P-Regular", size: 18))
                .foregroundStyle(.white)
            Text(label)
                .font(.custom("PressStart2P-Regular", size: 14))
                .foregroundStyle(.appYellow2)
        }
        .padding()
        .background {
            Rectangle()
                .fill(.appYellow1)
                .stroke(.appBrown1, lineWidth: 6)
        }
    }
}

#Preview {
    NutritionFactsCard(value: 120, measurement: "kkal",label: "calories")
        .padding()
}
