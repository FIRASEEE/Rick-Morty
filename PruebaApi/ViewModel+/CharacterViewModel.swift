//
//  CharacterViewModel.swift
//  PruebaApi
//
//  Created by alumno on 24/10/25.
//

import Foundation

class CharacterViewModel {
    
    private var characters: [Character] = []
    
    
    func loadCharacters(completion : @escaping (Bool) -> Void) {
        //PeticionApi
        /*
        characters = [ Character(name: "Rick Sanchez", status: "Vivo", species: "Humano"),
        Character(name: "Sanchez", status: "Vivo", species: "Humano"),
        Character(name: "Morty", status: "Vivo", species: "Humano"),
        ]
         */
        
        guard let url = URL(string: "https://rickandmortyapi.com/api/character") else {
            print("url invalid")
            completion(false)
            return }
        
        URLSession.shared.dataTask(with: url){
            data, _, error in
            if let error = error {
                print("error al realizar la peticion")
                completion(false)
            }
            
            guard let data = data else {
                print("no hay data")
                completion(false)
                return
            }
            
            do {
                let decoded = try JSONDecoder().decode(CharacterResponse.self, from: data)
                self.characters = decoded.results
                print ("Cargados \(decoded.results.count) Personajes ")
                completion(true)
            } catch {
                print ("error al decodificar")
                completion(false)
            }
        }.resume()
    }
    
    func numberOfItems() -> Int {
        return characters.count
    }
    
    func item(at index: Int) -> Character {
        return characters[index]
    }
}
