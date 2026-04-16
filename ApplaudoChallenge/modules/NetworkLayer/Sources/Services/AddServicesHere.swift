import Combine
import Moya
import Foundation

public protocol CatListServiceProtocol {
    func fetchBreedList() -> AnyPublisher<[Breed], NetworkError>
}

struct CatListService: CatListServiceProtocol {
    let networkRequester: NetworkingRequesterType
  
    init(networkRequester: NetworkingRequesterType) {
        self.networkRequester = networkRequester
    }
    
    func fetchBreedList() -> AnyPublisher<[Breed], NetworkError> {
        let request = CatInformationTarget.getBreeds
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return networkRequester.execute(
            request: request,
            using: decoder
        )
    }
}
