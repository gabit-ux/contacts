//
//  ViewController.swift
//  todoList
//
//  Created by Karina on 18.05.2026.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var firstNameTF: UITextField!
    
    
    @IBOutlet weak var lastNameTF: UITextField!
    
    
    @IBOutlet var phoneTF: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    
    
    @IBAction func addTask(_ sender: Any) {
        
        guard
            let firstName = firstNameTF.text,
            let lastName = lastNameTF.text,
            let phone = phoneTF.text
        else {
            return
        }
        
        let newTask = TaskItem(
            firstName: firstName,
            lastName: lastName,
            phone: phone
        )
        
        do {
            
            if let data = UserDefaults.standard.data(forKey: "taskItemArray") {
                
                var array = try JSONDecoder().decode([TaskItem].self, from: data)
                
                array.append(newTask)
                
                let encodedData = try JSONEncoder().encode(array)
                
                UserDefaults.standard.set(encodedData, forKey: "taskItemArray")
                
            } else {
                
                let encodedData = try JSONEncoder().encode([newTask])
                
                UserDefaults.standard.set(encodedData, forKey: "taskItemArray")
            }
            
        } catch {
            print("unable to encode \(error)")
        }
        
        firstNameTF.text = ""
        lastNameTF.text = ""
        phoneTF.text = ""
        
        
        
        //if let taskArray = UserDefaults.standard.stringArray(forKey: "taskArray") as? [String] {
        //  var array = taskArray
        
        //array.append(task)
        
        //UserDefaults.standard.setValue(array, forKey: "taskArray")
        
        //} else {
        //  UserDefaults.standard.setValue([task], forKey: "taskArray")
        //}
        
    }
}
