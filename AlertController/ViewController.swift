//
//  ViewController.swift
//  AlertController
//
//  Created by İlkin Soydaş on 22.08.2025.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var passwordAgainTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func signUpButton(_ sender: Any) {
        
        if (emailTextField.text == "") {
            messages(message: "Email yanlış verildi", title: "Hata mesajı")
        }
        
        else if (passwordTextField.text == "") {
            messages(message: "Şifre yanlış verildi", title: "Hata mesajı")
            
        }
        
        else if (passwordTextField.text != passwordAgainTextField.text) {
            messages(message: "Şifreler eşleşmedi", title: "Hata mesajı")
        }
         
        else {
            messages(message: "Hesabınız başarıyla oluşturuldu", title: "Tebrikler")
        }
        
       
        
    }
    
    func messages(message: String, title: String) {
        let alertMessage = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        
        let okButton = UIAlertAction(title: "OK", style: UIAlertAction.Style.default) { (UIAlertAction) in
            //OK Butonuna tıklayınca olanlar
            print("ok button tıklandı")
        }
        
        alertMessage.addAction(okButton)
        
        self.present(alertMessage, animated: true, completion: nil)
    }
    
}

