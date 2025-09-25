//
//  CharacterDto.swift
//  rnm
//
//  Created by OverPowerPWND Keeper83 on 25/9/25.
//

import Foundation

//struct CharactersResponseDTO: Codable {
//    let results: [CharacterDTO]
//}

struct CharacterDTO: Codable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let origin: LocationInfoDTO
    let location: LocationInfoDTO
    let image: String
    let episode: [String]
    let url: String
    let created: String
}

struct LocationInfoDTO: Codable {
    let name: String
    let url: String
}
