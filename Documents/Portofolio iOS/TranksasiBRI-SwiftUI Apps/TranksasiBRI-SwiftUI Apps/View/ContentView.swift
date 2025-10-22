//
//  ContentView.swift
//  TranksasiBRI-SwiftUI Apps
//
//  Created by Siti Hafsah on 22/10/25.
//

import SwiftUI

struct ContentView: View {

    @StateObject var viewModel = TransaksiBRIViewModel()
    
    var body: some View {
        NavigationView {
            VStack(alignment: .leading) {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let data = viewModel.transactionResponse {
                    // Header
                    HeaderView(data: data)
                    ButtonView()

                    // Transaction List
                    List(data.transactions) { transaction in
                        TransaksiListTableView(transaction: transaction)
                    }
                    .listStyle(.plain)
                } else if let error = viewModel.errorMessage {
                    Text("Error: \(error)")
                        .foregroundColor(.red)
                        .padding()
                }
            }
            .navigationTitle("Daftar Transaksi")
            .onAppear {
                viewModel.fetchPaymentHistory()
            }
        }
    }
}

#Preview {
    ContentView()
}
