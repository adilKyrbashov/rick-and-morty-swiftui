//
//  ContentView.swift
//  rnm
//
//  Created by OverPowerPWND Keeper83 on 25/9/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel: CharacterViewModel
    init() {
        let repository = CharacterRepositoryImpl()
        let useCase = GetCharactersUseCaseImpl(repository: repository)
        let state = CharacterState()
        _viewModel = StateObject(wrappedValue: CharacterViewModel(getCharacterUseCase: useCase, state: state))
    }
    
    var body: some View {
        CharactersListView(viewModel: viewModel)
    }
}
