//
//  AddCatViewModel.swift
//  ApplaudoChallenge
//
//  Created by Sergio Acosta on 16/04/26.
//

import SwiftUI
import NetworkLayer
import LocalDataLayer
import Combine

class AddCatViewModel: ObservableObject {
    private let localStoreService: SaveCatServiceProtocol
    private var cancellable = Set<AnyCancellable>()
    @Published var position = ScrollPosition(edge: .top)
    @Published var errors: [AddBasicInfoFocusState: String] = [:]
    @Published var customTrait: String = ""
    @Published var selectedTemperaments = Set<String>()
    @Published var affectionLevel: Int = 0
    @Published var intelligence: Int = 0
    @Published var adaptability: Int = 0
    @Published var imageText: String = ""
    
    @Published var currentStep: Int = 0
        
    let stepTitles = ["Basic Info", "Details", "Review"]
    var texts: [AddBasicInfoFocusState: String] = [
        .breedName: "",
        .origin: "",
        .lifeSpan: "",
        .description: "",
    ]
    var suggestedTraits = SuggestedTraits.traits
    
    init(localStoreService: SaveCatServiceProtocol) {
        self.localStoreService = localStoreService
    }
    
    func addTrait() {
        guard !customTrait.isEmpty else { return }
        suggestedTraits.insert(customTrait, at: 0)
        selectedTemperaments.insert(customTrait)
        customTrait = ""
    }
    
    func textInputBinding(for focusedValue: AddBasicInfoFocusState) -> Binding<String> {
        return Binding(
            get: { [weak self] in
                guard let self = self else { return ""}
                return self.texts[focusedValue] ?? ""
            }, set: { [weak self] newValue in
                guard let self = self else { return }
                texts[focusedValue] = newValue
                addErrorIfNeeded(
                    from: focusedValue,
                    text: newValue,
                    error: focusedValue.texfFieldModel.error
                )
            }
        )
    }
        
    private func addErrorIfNeeded(from focusedValue: AddBasicInfoFocusState, text: String, error: String) {
        self.errors[focusedValue] = text.isEmpty ? error : nil
    }
    
    func validateTextField(from focusedValue: AddBasicInfoFocusState) {
        errors[focusedValue] = (self.texts[focusedValue] ?? "").isEmpty ? focusedValue.texfFieldModel.error : nil
    }
    
    func validateBasicInfo() -> Bool {
        let validation = texts.reduce(true) { (result, model) -> Bool in
            if model.key == .description { return result }
            return result && !model.value.isEmpty
        }
        
        return validation && !selectedTemperaments.isEmpty
    }
    
    func validateDetailInfo() -> Bool {
        guard let text = texts[.description] else { return false }
        return !text.isEmpty
    }
    
    func getBreed() -> Breed {
        Breed(
            id: UUID().uuidString,
            name: texts[.breedName] ?? "",
            origin: texts[.origin] ?? "",
            temperament: selectedTemperaments.joined(separator: ", "),
            description: texts[.description] ?? "",
            lifeSpan: texts[.lifeSpan] ?? "",
            affectionLevel: affectionLevel,
            intelligence: intelligence,
            adaptability: adaptability,
            image: CatImage.mock
        )
    }
    
    func saveBreed(completion: @escaping () -> ()) {
        Task { @MainActor in
            localStoreService
                .save(breed: getBreed())
                .sink { [weak self] in
                    DispatchQueue.main.async {
                        self?.cleanView(completion: completion)
                    }
                }.store(in: &cancellable)
        }
    }
    
    private func cleanView(completion: @escaping () -> ()) {
        errors = [:]
        customTrait = ""
        selectedTemperaments = Set<String>()
        affectionLevel = 0
        intelligence = 0
        adaptability = 0
        imageText = ""
        currentStep = 0
        texts = [
            .breedName: "",
            .origin: "",
            .lifeSpan: "",
            .description: "",
        ]
        suggestedTraits = SuggestedTraits.traits
        
        position.scrollTo(edge: .top)
        
        completion()
    }
}
