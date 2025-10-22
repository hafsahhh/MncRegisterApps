//
//  NetworkManager.swift
//  TranksasiBRI-SwiftUI Apps
//
//  Created by Siti Hafsah on 22/10/25.
//

import Foundation
import Combine
import Alamofire

final class TransactionService {
    static let shared = TransactionService()
    private init() {}

    func fetchTransactions(completion: @escaping (Result<TransactionResponse, AFError>) -> Void)
    {
        let url = "http://localhost:3006/transactions"
        AF.request(url)
          .responseDecodable(of: TransactionResponse.self) { response in
              switch response.result {
              case .success(let data):
                  completion(.success(data))
              case .failure(let error):
                  completion(.failure(error))
              }
          }

    }
}
