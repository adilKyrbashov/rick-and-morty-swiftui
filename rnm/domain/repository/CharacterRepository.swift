//
//  CharacterRepository.swift
//  rnm
//
//  Created by OverPowerPWND Keeper83 on 25/9/25.
//

import Foundation

protocol CharacterRepository {
    func getCharacters(page: Int) async throws -> CharacterPage
    func getCharacter(by id: Int) async throws -> Character
}
