//
//  CharactersListView.swift
//  rnm
//
//  Created by OverPowerPWND Keeper83 on 25/9/25.
//

import Foundation
import SwiftUI

struct CharactersListView: View {
    @StateObject var viewModel: CharacterViewModel
    
    var body: some View {
        NavigationView {
            List(viewModel.state.characters, id: \.id) { character in
                HStack {
                    AsyncImage(url: URL(string: character.image)) { image in
                        image.resizable()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                    
                    VStack(alignment: .leading) {
                        Text(character.name)
                            .font(.headline)
                        Text("\(character.species) - \(character.status)")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
            }
            .navigationTitle("Rick & Morty")
        }
    }
}
