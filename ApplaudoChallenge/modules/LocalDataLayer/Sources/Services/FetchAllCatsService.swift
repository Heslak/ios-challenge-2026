//
//  FetchAllCatsService.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import Combine
import NetworkLayer
import Foundation

struct FetchAllCatsService: FetchAllCatsServiceProtocol {
    let localDataStore: LocalDataStorable
  
    init(localDataStore: LocalDataStorable) {
        self.localDataStore = localDataStore
    }
    
    func fetchAllBreeds() -> AnyPublisher<[Breed], Never> {
        return Future { completion in
            completion(.success(localDataStore.fetchAll()))
        }.eraseToAnyPublisher()
    }
}
