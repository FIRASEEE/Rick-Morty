//
//  DetailViewController.swift
//  PruebaApi
//
//  Created by alumno on 27/10/25.
//


import UIKit
class DetailViewController : UIViewController {
    
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var characterImage: UIImageView!
    
    @IBOutlet weak var dimensionLabel: UILabel!
    @IBOutlet weak var tipoLabel: UILabel!
    @IBOutlet weak var episodeLabel: UILabel!
    @IBOutlet weak var especieLabel: UILabel!
    @IBOutlet weak var estadoLabel: UILabel!
    @IBOutlet weak var nombreLabel: UILabel!
    
    var character: Character?

    
    override func loadView() {
        super.loadView()
        guard let character = character else { return }
        loadImage(from: character.image)
        nameLabel.text = character.name
        estadoLabel.text = "Estado: \(character.status)"
                especieLabel.text = "Especie: \(character.species)"
                episodeLabel.text = "Episodios: \(character.episode.count)"
        
        
        cargarOriginData(from: character.origin.url)
        
    }
        private func loadImage(from urlString: String) {
                guard let url = URL(string: urlString) else { return }
                
             
                
                URLSession.shared.dataTask(with: url) { data, _, error in
                    if let error = error {
                        print("Error descargando imagen: \(error.localizedDescription)")
                        return
                    }
                    
                    if let data = data, let image = UIImage(data: data) {
                        DispatchQueue.main.async {
                            self.characterImage.image = image
                        }
                    }
                }.resume()
            }
    private func cargarOriginData(from urlString: String) {
        
     
        
     
        guard let url = URL(string: urlString) else {
            print("URL de origen inválida o vacía.")
            DispatchQueue.main.async {
            self.nombreLabel.text = "Nombre: Desconocido"
            self.tipoLabel.text = "Tipo: Desconocido"
            self.dimensionLabel.text = "Dimensión: Desconocida"
                    }
            return
        }
        
    
        URLSession.shared.dataTask(with: url) { data, _, error in
             if let error = error {
                print("Error descargando datos de origen: \(error.localizedDescription)")
                return
            }
            
            guard let data = data else { return }
            
       
            do {
               
                let originData = try JSONDecoder().decode(OriginData.self, from: data)
                DispatchQueue.main.async {
                    self.nombreLabel.text = "Nombre: \(originData.name)"
                    self.tipoLabel.text = "Tipo: \(originData.type)"
                    self.dimensionLabel.text = "Dimensión: \(originData.dimension)"
                }
                
            } catch {
                print("Error al decodificar origen: \(error)")
            }
        }.resume()
    }
}
