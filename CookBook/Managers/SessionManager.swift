//
//  SessionManager.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 16/10/25.
//

import Foundation

class SessionManager: ObservableObject {
    
    @Published var sessionState: SessionState = .loggedOut
    
}
