//
//  HeaderView.swift
//  TranksasiBRI-SwiftUI Apps
//
//  Created by Siti Hafsah on 22/10/25.
//

import Foundation
import SwiftUI

struct HeaderView: View {
    let data: TransactionResponse
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(data.outletName)
                .font(.headline)
            
            HStack {
                Text("Rp\(data.totalAmount.formatted())")
                    .font(.subheadline)
                    .bold()
                Text(". \(data.totalTransactions) Transaksi")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .ignoresSafeArea(edges: .top)
            }
            
            HStack {
                Text("EDC: \(data.edcNumber)")
                    .font(.footnote)
                    .foregroundColor(.gray)
                
                Spacer()
                Button("Ubah Outlet") {}
                    .font(.footnote)
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(radius: 2)
        .padding(.horizontal)
    }
}

#Preview {
    HeaderView(
        data: TransactionResponse(
            outletName: "Outlet Hafsah",
            totalAmount: 200000,
            totalTransactions: 10,
            edcNumber: "EDC98765",
            transactions: []
        )
    )
}
