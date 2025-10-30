//
//  DetailsViewController.swift
//  RedoLouay
//
//  Created by Apple Esprit on 14/10/2025.
//

import UIKit
import CoreData

class DetailsViewController: UIViewController {
    
    //var
    var movieTitle:String?
    
    
    //widgets
    
    
    @IBOutlet weak var movieImage: UIImageView!
    
    @IBOutlet weak var movieLabel: UILabel!
    //ibactions
    
    
    
    
    @IBAction func saveMovie(_ sender: UIButton) {
        if checkMovie(){ 
            let alert = UIAlertController(title: "warning", message: "alredy exist", preferredStyle: .alert)
            let action = UIAlertAction(title: "Got it ", style: .cancel , handler: nil)
            alert.addAction(action)
            self.present(alert, animated: true)
            
            
        }else{        InsertItem()
}
    }
    
    //functions
    override func viewDidLoad() {
        super.viewDidLoad()
        movieImage.image = UIImage(named: movieTitle!)
        movieLabel.text = movieTitle!
        // Do any additional setup after loading the view.
    }
    
    func InsertItem() {
        //3 etape for crud
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let persistentContainer = appDelegate.persistentContainer
        let manageContext = persistentContainer.viewContext
        
        
        let entityDescription = NSEntityDescription.entity(forEntityName: "Movies", in: manageContext)
        let object = NSManagedObject(entity: entityDescription!, insertInto: manageContext)
        object.setValue(movieTitle, forKey: "movieName")
        do {
            try manageContext.save()
            print("SUCCESS")
        }catch{
            print ( "INSERT ERROR ")
            
        }

}
    
    func checkMovie() -> Bool {
        var movieExist = false
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let persistentContainer = appDelegate.persistentContainer
        let manageContext = persistentContainer.viewContext
        
        let request = NSFetchRequest<NSManagedObject>(entityName: "Movies")
        let predicate = NSPredicate(format: "movieName = %@", movieTitle!)
        request.predicate = predicate
        do {
            let result = try manageContext.fetch(request)
            if result.count>0 {
                movieExist = true
            }
            
        }catch{print("fetching Error") }
        
        
        return movieExist
        
        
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
