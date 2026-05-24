//
//  PersonViewController.swift
//  todoList
//
//  Created by Karina on 24.05.2026.
//

import Foundation
import UIKit

class PersonViewController: UIViewController {
    var taskItem: TaskItem?
    var onSave: ((TaskItem) -> Void)?
    
    
    @IBOutlet weak var firstNameField: UITextField!
    
    
    @IBOutlet weak var lastNameField: UITextField!
    
    
    @IBOutlet weak var phoneField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        firstNameField.text = taskItem?.firstName
        lastNameField.text = taskItem?.lastName
        phoneField.text = taskItem?.phone
    }
    
    
    
    @IBAction func Изменить(_ sender: Any) {
        
        guard var item = taskItem else { return }

            item.firstName = firstNameField.text ?? ""
            item.lastName = lastNameField.text ?? ""
            item.phone = phoneField.text ?? ""

            onSave?(item)

            navigationController?.popViewController(animated: true)
        
        }
    
    
    
    
    
    
    
    
    
    
    
    
    
}

