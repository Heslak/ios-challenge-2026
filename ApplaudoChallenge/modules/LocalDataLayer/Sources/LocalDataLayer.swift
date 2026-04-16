import Foundation
import NetworkLayer
import Combine

// MARK: - LocalDataLayer Module
// Public-facing entry point for the LocalDataLayer package.
// Import this module in any feature target that needs to perform API requests.

public struct LocalDataFactory {
    @MainActor public static func makeFetchAllCatsService() -> FetchAllCatsServiceProtocol? {
        guard let localDataStorable = try? LocalDataStore() else {
            return nil
        }
        return FetchAllCatsService(localDataStore: localDataStorable)
    }
    
    @MainActor public static func makeSaveCatService() -> SaveCatServiceProtocol? {
        guard let localDataStorable = try? LocalDataStore() else {
            return nil
        }
        return SaveCatService(localDataStore: localDataStorable)
    }
}

public protocol FetchAllCatsServiceProtocol {
    func fetchAllBreeds() -> AnyPublisher<[Breed], Never>
}

public protocol SaveCatServiceProtocol {
    func save(breed: Breed) -> AnyPublisher<Void, Never>
}
