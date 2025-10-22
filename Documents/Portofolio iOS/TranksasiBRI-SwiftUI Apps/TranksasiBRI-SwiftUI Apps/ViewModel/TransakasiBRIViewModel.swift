//
//  TransakasiBRIViewModel.swift
//  TranksasiBRI-SwiftUI Apps
//
//  Created by Siti Hafsah on 22/10/25.
//

import Foundation
import Combine

final class TransaksiBRIViewModel: ObservableObject {
    @Published var transactionResponse: TransactionResponse?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    func fetchPaymentHistory() {
        isLoading = true
        
        TransactionService.shared.fetchTransactions { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case.success(let data):
                    self?.transactionResponse = data
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
