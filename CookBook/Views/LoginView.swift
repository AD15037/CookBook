//
//  LoginView.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 15/10/25.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var viewModel = LoginViewModel()
    @EnvironmentObject var sessionManager: SessionManager
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Email")
                .font(.system(size: 15))
            TextField("Email", text: $viewModel.email)
                .keyboardType(.emailAddress)
                .textFieldStyle(AuthTextFieldStyle())
            Text("Password")
                .font(.system(size: 15))
            PasswordComponentView(showPassword: $viewModel.showPassword, password: $viewModel.password)         //Isko Component banayaa because If condition(Binding something) thee to isse TextFieldStyle nahi banaa sakte the
            Button {
                sessionManager.sessionState = .loggedIn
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
                    viewModel.presentRegisterView = true
                } label: {
                    Text("Register Now")
                        .font(.system(size: 14, weight: .semibold))
                }
                Spacer()
            }
            .padding(.top, 20)
        }
        .padding(.horizontal, 10)
        .fullScreenCover(isPresented: $viewModel.presentRegisterView) {
            RegisterView()
        }
    }
}

#Preview {
    LoginView()
        .environmentObject(SessionManager())
}


