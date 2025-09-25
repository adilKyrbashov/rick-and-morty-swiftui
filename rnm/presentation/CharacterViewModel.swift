//
//  CharacterViewModel.swift
//  rnm
//
//  Created by OverPowerPWND Keeper83 on 25/9/25.
//

import Foundation
import SwiftUI

class CharacterViewModel: ObservableObject {
    private let getCharacterUseCase: GetCharactersUseCase
    @Published var state: CharacterState
    
    init(getCharacterUseCase: GetCharactersUseCase, state: CharacterState) {
        self.getCharacterUseCase = getCharacterUseCase
        self.state = state
        loadCharacters()
    }
    
    private func loadCharacters(page: Int = 1) {
        Task {
            do {
                let pageResult = try await getCharacterUseCase.execute(page: page)
                self.state.characters = pageResult.results
                print("@@@ viewModel pagerResult: \(pageResult.results) and \(pageResult.info)")
            } catch {
                print("@@@ Error loading characters: \(error)")
            }
        }
    }
}

struct CharacterState {
    var characters: [Character] = []
}
