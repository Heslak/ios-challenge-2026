import Foundation
import Moya

// MARK: - NetworkLayer Module
// Public-facing entry point for the NetworkLayer package.
// Import this module in any feature target that needs to perform API requests.

public struct NetworkFactory {
    public static func makeCatListService() -> CatListServiceProtocol {
        let internalRequester = NetworkingRequester(provider: .networkingProvider())
        return CatListService(networkRequester: internalRequester)
    }
}
