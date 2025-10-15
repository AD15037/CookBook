//
//  LoginView.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 15/10/25.
//

import SwiftUI

struct LoginView: View {
    
    @State private var email = ""
    @State private var password = ""
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Email")
                .font(.system(size: 15))
            TextField("Email", text: $email)
                .font(.system(size: 14))
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
            Rectangle()
                .fill(Color.border)
                .frame(height: 1)
                .padding(.bottom, 15)
            Text("Password")
                .font(.system(size: 15))
            SecureField("Password", text: $password)
                .font(.system(size: 14))
            Rectangle()
                .fill(Color.border)
                .frame(height: 1)
                .padding(.bottom, 15)
            
            Button {
                
            } label: {
                Text("Login")
                    .font(.system(size: 15, weight: .semibold))
                    .padding(12)
                    .foregroundStyle(Color.white)
                    .frame(maxWidth: .infinity)
                    .background(Color.green)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
            HStack {
                Spacer()
                Text("Don't have an account?")
                    .font(.system(size: 14))
                Button {
                    
                } label: {
                    Text("Register Now")
                        .font(.system(size: 14, weight: .semibold))
                }

                Spacer()
            }
            .padding(.top, 20)
        }
        .padding(.horizontal, 10)
    }
}

#Preview {
    LoginView()
}
