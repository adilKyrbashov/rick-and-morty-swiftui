//
//  GetCharacterByIdUseCase.swift
//  rnm
//
//  Created by OverPowerPWND Keeper83 on 25/9/25.
//

import Foundation

protocol GetCharacterByIdUseCase {
    func execute(id: Int) async throws -> Character
}

final class GetCharacterByIdUseCaseImpl: GetCharacterByIdUseCase {
    private let repository: CharacterRepository
    
    init(repository: CharacterRepository) {
        self.repository = repository
    }
    
    func execute(id: Int) async throws -> Character {
        try await repository.getCharacter(by: id)
    }
}
