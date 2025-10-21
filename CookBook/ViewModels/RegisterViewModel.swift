//
//  RegisterViewModel.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 16/10/25.
//

import Foundation
import SwiftUI
import FirebaseAuth

@Observable
class RegisterViewModel {
    
    var username = ""
    var email = ""
    var showPassword = false
    var password = ""
    
    func signup() async {
        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
        } catch {
            
        }
    }
    
}
