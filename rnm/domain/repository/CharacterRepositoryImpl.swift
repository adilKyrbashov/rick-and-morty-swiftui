//
//  CharacterRepositoryImpl.swift
//  rnm
//
//  Created by OverPowerPWND Keeper83 on 25/9/25.
//

import Foundation

final class CharacterRepositoryImpl: CharacterRepository {
    
    private let baseUrl = "https://rickandmortyapi.com/api"
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func getCharacter(by id: Int) async throws -> Character {
        guard let url = URL(string: "\(baseUrl)/character/\(id)") else {
            throw NSError(domain: "Invalid URL", code: 0)
        }
        
        let (data, _) = try await session.data(from: url)
        let dto = try JSONDecoder().decode(CharacterDTO.self, from: data)
        return dto.toDomain()
    }
    
    func getCharacters(page: Int) async throws -> CharacterPage {
        guard let url = URL(string: "\(baseUrl)/character?page=\(page)") else {
            throw NSError(domain: "Invalid URL", code: 0)
        }
        
        print("🌐 Fetching URL: \(url.absoluteString)")
        
        let (data, _) = try await session.data(from: url)
        let dto = try JSONDecoder().decode(CharactersResponseDTO.self, from: data)
        
        print("📦 Received data: \(data.count) bytes")
        
        return dto.toDomain()
    }
}
