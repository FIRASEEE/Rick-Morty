//
//  Origin.swift
//  PruebaApi
//
//  Created by alumno on 27/10/25.
//

import Foundation

struct Origin : Codable {
    let name : String
    let url : String
}

struct OriginData : Codable  {
    let name : String
    let type : String
    let dimension : String
}
