//
//  ButtonView.swift
//  TranksasiBRI-SwiftUI Apps
//
//  Created by Siti Hafsah on 22/10/25.
//

import Foundation
import SwiftUI

struct ButtonView: View {
    var body: some View {
        HStack {
            Text("Kartu")
                .fontWeight(.semibold)
                .padding(.vertical, 8)
                .padding(.horizontal, 16)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(10)
            Text("QRIS")
                .foregroundColor(.gray)
            Spacer()
            Button("Filter") { }
                .font(.subheadline)
                .foregroundColor(.blue)
        }
        .padding(.horizontal)
    }
}

#Preview {
    ButtonView()
}
