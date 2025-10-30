//
//  FavoritesViewController.swift
//  RedoLouay
//
//  Created by Apple Esprit on 15/10/2025.
//

import UIKit
import CoreData

class FavoritesViewController: UIViewController,UITableViewDataSource,UITableViewDelegate {
    
    var favorites =  [String]()
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return favorites.count //7 elements
        
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "mCell")
        let contentView = cell?.contentView
        
        let label = contentView?.viewWithTag(1) as! UILabel
        let imageView = contentView?.viewWithTag(2) as! UIImageView
        
        label.text = favorites[indexPath.row];
        imageView.image = UIImage(named:favorites[indexPath.row]);
                                             
        return cell!
    }
    

    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            deleteItem(index: indexPath.row)
            favorites.remove(at: indexPath.row)
            tableView.reloadData()
        }
    }
    
    
    
    
    
    //functions
    func  deleteItem(index: Int){
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let persistentContainer = appDelegate.persistentContainer
        let manageContext = persistentContainer.viewContext
        
        let request = NSFetchRequest<NSManagedObject>(entityName: "Movies")
        let predicate = NSPredicate(format: "movieName = %@", favorites[index])
        request.predicate = predicate
        do
        {
            
           let result = try manageContext.fetch(request)
            if result.count > 0 {
                
                let obj = result [0]
                
                manageContext.delete(obj)
                print("Deleting Success")

            }
            
        }catch{
            print("fetching errror")
        }

        
        
    }
    
    
    
    
    func fetchData() {
        
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let persistentContainer = appDelegate.persistentContainer
        let manageContext = persistentContainer.viewContext
            let request = NSFetchRequest<NSManagedObject>(entityName: "Movies")
        do {
            let result = try manageContext.fetch(request)
            for item in result {
                favorites.append(item.value(forKey: "movieName") as! String)
            }
            
            
        }catch{
            print("INSERT ERROR")
        }
        
    }
    
    
    
    
    
    
    
    

    override func viewDidLoad() {
        super.viewDidLoad()
        fetchData()

        // Do any additional setup after loading the view.
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
