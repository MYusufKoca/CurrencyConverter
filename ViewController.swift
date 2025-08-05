//
//  ViewController.swift
//  currencyConverter
//
//  Created by Mehmet Yusuf Koca on 10.04.2025.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var tlLabel: UILabel!
    @IBOutlet weak var usdLabel: UILabel!
    @IBOutlet weak var eurLabel: UILabel!
    @IBOutlet weak var jpyLabel: UILabel!
    @IBOutlet weak var cadLabel: UILabel!
    @IBOutlet weak var chfLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    @IBAction func getRatesClicked(_ sender: Any) {
        
        let url = URL(string: "http://data.fixer.io/api/latest?access_key=396ffd32134c1e23315d929944eabb19" )
        let session = URLSession.shared
        let task = session.dataTask(with: url!) { (data, response, error) in
            if error != nil {
                let alert = UIAlertController(title: "error", message: error?.localizedDescription, preferredStyle:UIAlertController.Style.alert)
                let okButton =  UIAlertAction(title: "okay", style:.default, handler: nil)
                alert.addAction(okButton)
                self.present(alert, animated: true, completion: nil)
            }
            else {
                if data != nil {
                    
                    do {
                        
                        let jsonResponse = try JSONSerialization.jsonObject(with: data! , options: JSONSerialization.ReadingOptions.mutableContainers) as! Dictionary<String, Any>
                        
                        
                        DispatchQueue.main.async {
                            if let rates = jsonResponse["rates"] as? [String: Any] {
                                
                                if let cad = rates["CAD"] as? Double {
                                    self.cadLabel.text  = "CAD = \(cad)"}
                                    
                                if let turkish = rates["TRY"] as? Double {
                                    self.tlLabel.text  = "TRY = \(turkish)"}
                                        
                                if let usd = rates["USD"] as? Double {
                                    self.usdLabel.text  = "USD = \(usd)"}
                                            
                                if let eur = rates["EUR"] as? Double {
                                    self.eurLabel.text  = "EUR = \(eur)"}
                               
                                if let jpy = rates["JPY"] as? Double {
                                    self.jpyLabel.text  = "JPY = \(jpy)"}
                                
                                if let chf = rates["CHF"] as? Double {
                                    self.chfLabel.text  = "CHF = \(chf)"}
                                    
                                    }
                                            
                                }
                                        
                           
                        
                        
                    } catch {
                        print("error")
                    }
                    
                    
    }
                
    }
            
    }
        task.resume()
    }
    }
    



