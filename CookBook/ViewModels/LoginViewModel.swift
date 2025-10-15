//
//  LoginViewModel.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 15/10/25.
//

import Foundation

class LoginViewModel: ObservableObject {
    
    @Published var presentRegisterView = false
    @Published var email = ""
    @Published var password = ""
    @Published var showPassword = false
    
}

