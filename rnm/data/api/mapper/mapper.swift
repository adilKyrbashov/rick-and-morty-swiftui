//
//  mapper.swift
//  rnm
//
//  Created by OverPowerPWND Keeper83 on 25/9/25.
//

import Foundation

extension CharacterDTO {
    func toDomain() -> Character {
        Character(
            id: id,
            name: name,
            status: status,
            species: species,
            type: type,
            gender: gender,
            origin: origin.toDomain(),
            location: location.toDomain(),
            image: image,
            episode: episode,
            url: url,
            created: created
        )
    }
}

extension LocationInfoDTO {
    func toDomain() -> LocationInfo {
        LocationInfo(name: name, url: url)
    }
}

extension CharactersResponseDTO {
    func toDomain() -> CharacterPage {
        CharacterPage(
            info: info.toDomain(),
            results: results.map { $0.toDomain() }
        )
    }
}

extension PageInfoDTO {
    func toDomain() -> PageInfo {
        PageInfo(
            count: count,
            pages: pages,
            next: next,
            prev: prev
        )
    }
}
