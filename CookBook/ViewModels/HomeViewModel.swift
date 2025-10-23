//
//  HomeViewModel.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 17/10/25.
//

import Foundation
import SwiftUI
import FirebaseAuth

@Observable
class HomeViewModel {
    
    var showSignOutAlert = false
    var showAddReceipeView = false
    
    func signOut() -> Bool {
        do {
            try Auth.auth().signOut()
            return true
        } catch {
            print(error.localizedDescription)
            return false
        }
    }
    
}
