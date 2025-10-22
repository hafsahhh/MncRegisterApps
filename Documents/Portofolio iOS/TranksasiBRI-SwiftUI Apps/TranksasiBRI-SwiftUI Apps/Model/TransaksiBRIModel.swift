//
//  TransaksiBRIModel.swift
//  TranksasiBRI-SwiftUI Apps
//
//  Created by Siti Hafsah on 22/10/25.
//

import Foundation
struct Transaction: Codable, Identifiable {
    let id: Int
    let bankName: String
    let cardNumber: String
    let amount: Int
    let status: String
    let date: String
    let time: String
}

struct TransactionResponse: Codable {
    let outletName: String
    let totalAmount: Int
    let totalTransactions: Int
    let edcNumber: String
    let transactions: [Transaction]
}
