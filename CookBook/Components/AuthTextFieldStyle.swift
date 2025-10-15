//
//  AuthTextFieldStyle.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 15/10/25.
//

import Foundation
import SwiftUI

struct AuthTextFieldStyle: TextFieldStyle {
    
    func _body(configuration: TextField<Self._Label>) -> some View {                    //If you want to create a TextField Style then remember this.
        VStack {
            configuration
                .font(.system(size: 14))
                .textInputAutocapitalization(.never)
            Rectangle()
                .fill(Color.border)
                .frame(height: 1)
                .padding(.bottom, 15)
        }
    }
    
}
