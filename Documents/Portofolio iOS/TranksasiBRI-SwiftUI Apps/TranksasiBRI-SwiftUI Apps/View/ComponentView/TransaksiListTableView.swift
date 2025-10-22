//
//  TransaksiListTableView.swift
//  TranksasiBRI-SwiftUI Apps
//
//  Created by Siti Hafsah on 22/10/25.
//

import Foundation
import Combine
import SwiftUI

struct TransaksiListTableView: View {
    let transaction: Transaction
    
    var body: some View {
        HStack{
            Image(systemName: "creditcard.fill")
                .foregroundColor(.blue)
                .frame(width: 40, height: 40)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.bankName)
                    .font(.headline)
                Text(transaction.cardNumber)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Text("Rp \(transaction.amount.formatted())")
                    .foregroundColor(.blue)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text("\(transaction.date) \(transaction.time)")
                    .font(.caption)
                    .foregroundColor(.gray)
                Text(transaction.status)
                    .font(.caption)
                    .foregroundColor(.green)
            }
        }
        
        .padding(.vertical, 6)
    }
}
