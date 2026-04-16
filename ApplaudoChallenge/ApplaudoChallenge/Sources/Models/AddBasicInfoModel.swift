//
//  AddBasicInfoModel.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI

enum AddCatViewModelErrors {
    static let breedNameEmpty = "Please introduce the breed name"
    static let originEmpty = "Pleace introduce the origin of the breed"
    static let lifeSpanEmpty = "Pleace introduce the life span of the breed"
    static let temperamentsEmpty = "Pleace select at least one temperament"
    static let descriptionEmpty = "Pleace introduce ta brief description"
}

struct TextFieldInfoModel {
    let id: UUID = UUID()
    let label: String
    let placeholder: String
    let icon: String
    let focusedValue: AddBasicInfoFocusState
    let error: String
}
