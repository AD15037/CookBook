//
//  CapsuleTextFieldStyle.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 19/10/25.
//

import Foundation
import SwiftUI

struct CapsuleTextFieldStyle: TextFieldStyle {
    
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding()
            .background(
                Capsule()
                .fill(Color.primaryFormEntry)
            )
    }
}
