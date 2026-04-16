import Combine
import Moya
import Foundation

struct BreedsListService: BreedsListServiceProtocol {
    let networkRequester: NetworkingRequesterType
  
    init(networkRequester: NetworkingRequesterType) {
        self.networkRequester = networkRequester
    }
    
    func fetchBreedsList() -> AnyPublisher<[Breed], NetworkError> {
        let request = CatInformationTarget.getBreeds
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return networkRequester.execute(
            request: request,
            using: decoder
        ).eraseToAnyPublisher()
    }
}
