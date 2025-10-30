//
//  Character.swift
//  PruebaApi
//
//  Created by alumno on 24/10/25.
//

import Foundation



struct Character : Codable {
    let name: String
    let status: String
    let species: String
    let episode: [String]
    let origin : Origin
    let image : String
    
}

struct CharacterResponse : Codable {
    let results: [Character]
}
