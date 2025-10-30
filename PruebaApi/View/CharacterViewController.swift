//
//  CharacterViewController.swift
//  PruebaApi
//
//  Created by alumno on 24/10/25.
//

import UIKit
import UserNotifications
class CharacterViewController : UIViewController, UITableViewDelegate, UITableViewDataSource, UNUserNotificationCenterDelegate {
    
    @IBOutlet weak var charaterTable: UITableView!
    private let characterViewModel = CharacterViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        charaterTable.delegate = self
        charaterTable.dataSource = self
        UNUserNotificationCenter.current().delegate = self
        requestNotificationPermission()
        characterViewModel.loadCharacters { [weak self] exito in
            guard let self = self else { return }

       
            DispatchQueue.main.async {
                if exito {
                    self.charaterTable.reloadData()
                }

         
                
                let title = exito ? "Éxito" : "Error"
                let body = exito ? "Los personajes se cargaron correctamente." : "No se pudo conectar a la API."
                self.sendLoadNotification(title: title, body: body)
            }
        }
        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return characterViewModel.numberOfItems()
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 150
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let character = characterViewModel.item(at: indexPath.row)
        
        let cell = charaterTable.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! CharacterCell
        
        cell.nameLabel.text = character.name
        
        
        if let imageURL = URL(string: character.image) {
            URLSession.shared.dataTask(with: imageURL)
            { data, _, error in
                if let error = error {
                    print("error al descargar la imagen: \(error)")
                    return
                }
                if let data = data , let image = UIImage(data: data) {
                    DispatchQueue.main.async {
                        cell.CharacterimageView?.image = image
                    }
                }
            }.resume()
        }
        return cell
        
   
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDetail" {
            if let indexPath = charaterTable.indexPathForSelectedRow {
                let character = characterViewModel.item(at: indexPath.row)
                let detailViewController = segue.destination as! DetailViewController
                detailViewController.character = character
                
            }
        }
    }
    
   

    func requestNotificationPermission() {
        let center = UNUserNotificationCenter.current()
        
       
         center.delegate = self
        
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                print("Error al pedir permiso: \(error.localizedDescription)")
                return
            }
            
            if granted {
                print("¡Permiso concedido!")
            } else {
                print("Permiso denegado.")
            }
        }
    }
    func sendLoadNotification(title: String, body: String) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1.0, repeats: false)
        let request = UNNotificationRequest(identifier: "LoadNotification", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error al enviar notificación: \(error.localizedDescription)")
            }
        }
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
 
        completionHandler([.banner, .sound])
    }


    
}
