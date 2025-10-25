//
//  AddReceipeView.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 18/10/25.
//

import SwiftUI
import PhotosUI

struct AddReceipeView: View {
    
    @State var viewModel = AddReceipeViewModel()
    @StateObject var imageLoaderViewModel = ImageLoaderViewModel()
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("What's New")
                .font(.system(size: 26, weight: .bold))
                .padding(.top, 20)
            ZStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.primaryFormEntry)
                        .frame(height: 200)
                    Image(systemName: "photo.fill")
                }
                if let displayedReceipeImage = viewModel.displayedReceipeImage {
                    
                    displayedReceipeImage
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 200)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                        .clipped()
                }
            }
            .onTapGesture {
                viewModel.showImageOptions = true
            }
            Text("Receipe Name")
                .font(.system(size: 15, weight: .semibold))
                .padding(.top)
            TextField("", text: $viewModel.receipeName)
                .textFieldStyle(CapsuleTextFieldStyle())
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
            Text("Preparation Time")
                .font(.system(size: 15, weight: .semibold))
                .padding(.top)
            Picker(selection: $viewModel.preparationTime) {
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
            TextEditor(text: $viewModel.instructions)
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
        .photosPicker(isPresented: $viewModel.showLibrary, selection: $imageLoaderViewModel.imageSelection, matching: .images, photoLibrary: .shared())
        .onChange(of: imageLoaderViewModel.imageToUpload, { _, newValue in
            if let newValue = newValue {
                viewModel.displayedReceipeImage = Image(uiImage: newValue)
            }
        })
        .confirmationDialog("Upload an Image to your Receipe", isPresented: $viewModel.showImageOptions, titleVisibility: .visible) {
            Button {
                viewModel.showLibrary = true
            } label: {
                Text("Upload from Library")
            }
            Button {
                viewModel.showCamera = true
            } label: {
                Text("Upload from Camera")
            }
        }
        .fullScreenCover(isPresented: $viewModel.showCamera) {
            CameraPicker { image in
                viewModel.displayedReceipeImage = Image(uiImage: image)
            }
        }
    }
}

#Preview {
    AddReceipeView()
}
