//
//  CharactersResponseDto.swift
//  rnm
//
//  Created by OverPowerPWND Keeper83 on 25/9/25.
//

import Foundation

struct CharactersResponseDTO: Codable {
    let info: PageInfoDTO
    let results: [CharacterDTO]
}

struct PageInfoDTO: Codable {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}
