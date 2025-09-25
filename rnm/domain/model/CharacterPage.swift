//
//  CharacterPage.swift
//  rnm
//
//  Created by OverPowerPWND Keeper83 on 25/9/25.
//

import Foundation

struct CharacterPage {
    let info: PageInfo
    let results: [Character]
}

struct PageInfo {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}
