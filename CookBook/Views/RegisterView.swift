//
//  RegisterView.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 15/10/25.
//

import SwiftUI

struct RegisterView: View {
    
    @StateObject var viewModel = RegisterViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Username")
                .font(.system(size: 15))
            TextField("Username", text: $viewModel.username)
                .keyboardType(.emailAddress)
                .textFieldStyle(AuthTextFieldStyle())
            Text("Email")
                .font(.system(size: 15))
            TextField("Email", text: $viewModel.email)
                .keyboardType(.emailAddress)
                .textFieldStyle(AuthTextFieldStyle())
            Text("Password")
                .font(.system(size: 15))
            PasswordComponentView(showPassword: $viewModel.showPassword, password: $viewModel.password)
            Button {
                
            } label: {
                Text("Sign Up")
                    .font(.system(size: 15, weight: .semibold))
                    .padding(12)
                    .foregroundStyle(Color.white)
                    .frame(maxWidth: .infinity)
                    .background(Color.green)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            HStack {
                Spacer()
                Text("Already have an account?")
                    .font(.system(size: 14))
                Button {
                    dismiss()
                } label: {
                    Text("Login Now")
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
    RegisterView()
}
