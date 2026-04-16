//
//  NetworkingRequester.swift
//  ApplaudoChallenge
//
//  Created by Christian Rivera on 25/3/26.
//

import Foundation
import SwiftData
import NetworkLayer

final class LocalDataStore: @MainActor LocalDataStorable {
    public let container: ModelContainer
    
    public init() throws {
        self.container = try ModelContainer(for: BreedEntity.self)
    }
    
    @MainActor
    func save(breed: Breed) {
        let entity = BreedEntity(from: breed)
        container.mainContext.insert(entity)
        try? container.mainContext.save()
    }
    
    @MainActor
    func fetchAll() -> [Breed] {
        let descriptor = FetchDescriptor<BreedEntity>(sortBy: [SortDescriptor<BreedEntity>(\.date, order: .reverse)]
        )
        
        guard let savedData = try? container.mainContext.fetch(descriptor) else {
            return []
        }
        
        return savedData.map { $0.map() }
    }
}

protocol LocalDataStorable {
    func save(breed: Breed)
    func fetchAll() -> [Breed]
}
