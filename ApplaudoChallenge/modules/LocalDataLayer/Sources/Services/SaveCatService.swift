//
//  SaveCatService.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import Combine
import NetworkLayer
import Foundation

struct SaveCatService: SaveCatServiceProtocol {
    let localDataStore: LocalDataStorable
  
    init(localDataStore: LocalDataStorable) {
        self.localDataStore = localDataStore
    }
    
    func save(breed: Breed) -> AnyPublisher<Void, Never> {
        return Future { completion in
            localDataStore.save(breed: breed)
            completion(.success(Void()))
        }.eraseToAnyPublisher()
    }
}
