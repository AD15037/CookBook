//
//  AddReceipeView.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 18/10/25.
//

import SwiftUI

struct AddReceipeView: View {
    
    @State private var receipeName = ""
    @State private var preparationTime = 0
    @State private var instructions = ""
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("What's New")
                .font(.system(size: 26, weight: .bold))
                .padding(.top, 20)
            ZStack {
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color.primaryFormEntry)
                    .frame(height: 200)
                Image(systemName: "photo.fill")
            }
            Text("Receipe Name")
                .font(.system(size: 15, weight: .semibold))
                .padding(.top)
            TextField("", text: $receipeName)
                .textFieldStyle(CapsuleTextFieldStyle())
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
            Text("Preparation Time")
                .font(.system(size: 15, weight: .semibold))
                .padding(.top)
            Picker(selection: $preparationTime) {
                ForEach(0...120, id: \.self) { time in
                    if time % 5 == 0{
                        Text("\(time) minutes")
                            .font(.system(size: 15))
                            .tag(time)
                    }
                }
            } label: {
                Text("Prep Time")
            }
            Text("Cooking Instructions")
                .font(.system(size: 15, weight: .semibold))
                .padding(.top)
            TextEditor(text: $instructions)
                .frame(height: 150)
                .background(Color.primaryFormEntry)
                .scrollContentBackground(.hidden)
                .clipShape(RoundedRectangle(cornerRadius: 10))
            Button {
                
            } label: {
                Text("Add Receipe")
            }
            .buttonStyle(PrimaryButtonStyle())
            Spacer()
        }
        .padding(.horizontal)
    }
}

#Preview {
    AddReceipeView()
}
