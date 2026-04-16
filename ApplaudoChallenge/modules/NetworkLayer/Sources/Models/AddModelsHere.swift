public struct CatImage: Decodable {
    public let id: String
    public let url: String
    public let width: Int
    public let height: Int
    public static var mock: CatImage {
        return CatImage(
            id: "xnzzM6MBI",
            url: "https://cdn2.thecatapi.com/images/xnzzM6MBI.jpg",
            width: 2592,
            height: 1629
        )
    }
}

public struct Breed: Decodable {
    public let id: String
    public let name: String
    public let origin: String
    public let temperament: String
    public let description: String
    public let lifeSpan: String
    public let affectionLevel: Int
    public let intelligence: Int
    public let adaptability: Int
    public let wikipediaUrl: String?
    public let image: CatImage?
    
    public static var mock: Breed {
        return Breed(
            id: "abys",
            name: "Abyssinian",
            origin: "Egypt",
            temperament: "Active, Energetic, Independent, Intelligent, Gentle",
            description: "The Abyssinian is easy to care for, and a joy to have in your home. They’re affectionate cats and love both people and other animals.",
            lifeSpan: "14 - 15",
            affectionLevel: 5,
            intelligence: 5,
            adaptability: 5,
            wikipediaUrl: "https://en.wikipedia.org/wiki/Abyssinian_(cat)",
            image: CatImage.mock
        )
    }
}

extension Breed: Equatable {
    public static func == (lhs: Breed, rhs: Breed) -> Bool {
        lhs.id == rhs.id
    }
}
