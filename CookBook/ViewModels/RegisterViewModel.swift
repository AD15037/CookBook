//
//  RegisterViewModel.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 16/10/25.
//

import Foundation
import SwiftUI
import FirebaseAuth
import FirebaseFirestore

@Observable
class RegisterViewModel {
    
    var username = ""
    var email = ""
    var showPassword = false
    var password = ""
    var isLoading = false
    var errorMessage = ""
    var presentAlert = false
    
    func signup() async -> Bool {
        
        guard validateUsername() else {
            errorMessage = "Username must be Greater than 3 characters and Less than 25 characters."
            presentAlert = true
            return false
        }
        
        isLoading = true
        
        guard let usernameDocuments = try? await Firestore.firestore().collection("users").whereField("username", isEqualTo: username).getDocuments() else {
            errorMessage = "Something has gone wrong. Please try again later."
            presentAlert = true
            isLoading = false
            return false
        }
        
        guard usernameDocuments.documents.count == 0 else {
            errorMessage = "Username already exists."
            presentAlert = true
            isLoading = false
            return false
        }
        
        do {
            isLoading = true
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            let userId = result.user.uid
            let userData: [String: Any] = [
                "username": username,
                "email": email
            ]
            try await Firestore.firestore().collection("users").document(userId).setData(userData)
            isLoading = false
            return true
        } catch(let error) {
            errorMessage = "Login Failed"
            if let authErrorCode = AuthErrorCode(rawValue: error._code) {
                switch authErrorCode {
                case .emailAlreadyInUse:
                    errorMessage = "Email already in Use"
                case .invalidEmail:
                    errorMessage = "Invalid Email"
                case .weakPassword:
                    errorMessage = "Weak Password"
                default:
                    break
                }
            }
            isLoading = false
            presentAlert = true
            return false
        }
    }
    
    func validateUsername() -> Bool {
        username.count >= 3 && username.count < 25
    }
    
}
