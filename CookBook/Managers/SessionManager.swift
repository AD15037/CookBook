//
//  SessionManager.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 16/10/25.
//

import Foundation
import SwiftUI
import FirebaseAuth
import FirebaseCore

@Observable
class SessionManager {
    
    var sessionState: SessionState = .loggedOut
    var currentUser: User?
    
    init() {
        if FirebaseApp.allApps == nil {
            FirebaseApp.configure()
        }
        sessionState = Auth.auth().currentUser != nil ? .loggedIn : .loggedOut
    }
    
}
