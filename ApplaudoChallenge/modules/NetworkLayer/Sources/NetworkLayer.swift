import Foundation
import Moya
import Combine

// MARK: - NetworkLayer Module
// Public-facing entry point for the NetworkLayer package.
// Import this module in any feature target that needs to perform API requests.

public struct NetworkFactory {
    public static func makeBreedsListService() -> BreedsListServiceProtocol {
        let internalRequester = NetworkingRequester(provider: .networkingProvider())
        return BreedsListService(networkRequester: internalRequester)
    }
}

public protocol BreedsListServiceProtocol {
    func fetchBreedsList() -> AnyPublisher<[Breed], NetworkError>
}
