//
//  GetCharacterUseCase.swift
//  rnm
//
//  Created by OverPowerPWND Keeper83 on 25/9/25.
//

import Foundation

protocol GetCharactersUseCase {
    func execute(page: Int) async throws -> CharacterPage
}

final class GetCharactersUseCaseImpl: GetCharactersUseCase {
    private let repository: CharacterRepository
    
    init(repository: CharacterRepository) {
        self.repository = repository
    }
    
    func execute(page: Int) async throws -> CharacterPage {
        try await repository.getCharacters(page: page)
    }
}
