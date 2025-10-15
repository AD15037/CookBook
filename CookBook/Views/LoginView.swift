//
//  LoginView.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 15/10/25.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var viewModel = LoginViewModel()
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Email")
                .font(.system(size: 15))
            TextField("Email", text: $viewModel.email)
                .keyboardType(.emailAddress)
                .textFieldStyle(AuthTextFieldStyle())
            Text("Password")
                .font(.system(size: 15))
            if viewModel.showPassword {
                TextField("Password", text: $viewModel.password)
                    .textFieldStyle(AuthTextFieldStyle())
                    .overlay(alignment: .trailing) {
                        Button {
                            viewModel.showPassword = false
                        } label: {
                            Image(systemName: "eye")
                                .foregroundStyle(.black)
                                .padding(.bottom)
                        }
                    }
            } else {
                VStack {
                    SecureField("Password", text: $viewModel.password)
                        .font(.system(size: 14))
                    Rectangle()
                        .fill(Color.border)
                        .frame(height: 1)
                        .padding(.bottom, 15)
                }
                .overlay(alignment: .trailing) {
                    Button {
                        viewModel.showPassword = true
                    } label: {
                        Image(systemName: "eye.slash")
                            .foregroundStyle(.black)
                            .padding(.bottom)
                    }
                }
            }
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
}


