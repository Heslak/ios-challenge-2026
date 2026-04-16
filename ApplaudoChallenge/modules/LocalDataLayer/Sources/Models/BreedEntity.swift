//
//  BreedEntity.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//


import Foundation
import SwiftData
import NetworkLayer

@Model
final class BreedEntity {
    @Attribute(.unique) var id: String
    var name: String
    var origin: String
    var temperament: String
    var desc: String
    var lifeSpan: String
    var affectionLevel: Int
    var intelligence: Int
    var adaptability: Int
    var date = Date()
    
    @Relationship(deleteRule: .cascade) var image: CatImageEntity?

    init(from model: Breed) {
        id = model.id
        name = model.name
        origin = model.origin
        temperament =  model.temperament
        desc = model.description
        lifeSpan = model.lifeSpan
        affectionLevel = model.affectionLevel
        intelligence = model.intelligence
        adaptability = model.adaptability
        
        if let img = model.image {
            image = CatImageEntity(
                id: img.id,
                url: img.url,
                width: img.width,
                height: img.height
            )
        }
    }
    
    func map() -> Breed {
        let image: CatImage? = self.image?.map()
        
        return Breed(
            id: id,
            name: name,
            origin: origin,
            temperament: temperament,
            description: desc,
            lifeSpan: lifeSpan,
            affectionLevel: affectionLevel,
            intelligence: intelligence,
            adaptability: adaptability,
            image: image
        )
    }
}

@Model
final class CatImageEntity {
    var id: String
    var url: String
    var width: Int
    var height: Int
    
    init(
        id: String,
        url: String,
        width: Int,
        height: Int
    ) {
        self.id = id
        self.url = url
        self.width = width
        self.height = height
    }
    
    func map() -> CatImage {
        return CatImage(
            id: id,
            url: url,
            width: width,
            height: height
        )
    }
}
