//
//  AddReceipeViewModel.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 19/10/25.
//

import Foundation
import SwiftUI
import FirebaseStorage
import FirebaseAuth
import FirebaseFirestore

@Observable
class AddReceipeViewModel {
    
    var receipeName = ""
    var preparationTime = 0
    var instructions = ""
    var showImageOptions = false
    var showLibrary = false
    var displayedReceipeImage: Image?
    var receipeImage: UIImage?
    var showCamera = false
    var uploadProgress: Float = 0
    var isUploading = false
    var isLoading = false
    var showAlert = false
    var alertTitle = ""
    var alertMessage = ""
    
    func addReceipe(imageURL: URL, handler: @escaping (_ success: Bool) -> Void) {
        guard let userId = Auth.auth().currentUser?.uid else {
            createAlert(title: "Not Signed In", message: "Please Sign In To Create Receipes.")
            handler(false)
            return
        }
        guard receipeName.count >= 2 else {
            createAlert(title: "Invalid Receipe Name", message: "Receipe name must be 2 or more characters long.")
            handler(false)
            return
        }
        guard instructions.count >= 5 else {
            createAlert(title: "Invalid Instructions", message: "Instructions must be 5 or more characters long.")
            handler(false)
            return
        }
        guard preparationTime != 0 else {
            createAlert(title: "Invalid Preparation Time", message: "Preparation Time must be greater than 0")
            handler(false)
            return
        }
        isLoading = true
        let ref = Firestore.firestore().collection("receipes").document()
        let receipe = Receipe(id: ref.documentID, name: receipeName, image: imageURL.absoluteString, instructions: instructions, time: preparationTime, userId: userId)
        do {
            try Firestore.firestore().collection("receipes").document(ref.documentID).setData(from: receipe) { error in
                self.isLoading = false
                if let error = error {
                    print(error.localizedDescription)
                    self.createAlert(title: "Could not Save Receipe", message: "We could not save your receipe right now. Please try again later.")
                    handler(false)
                    return
                }
                handler(true)
            }
        } catch {
            createAlert(title: "Could not Save Receipe", message: "We could not save your receipe right now. Please try again later.")
            isLoading = false
            handler(false)
        }
    }
    
    private func createAlert(title: String, message: String) {
        alertTitle = title
        alertMessage = message
        showAlert = true
    }
    
    func upload() async -> URL? {
        //We have to specify the folders(Path) where we want to store our Image
        //Example :- images/userId/image.jpg
        
        guard let userId = Auth.auth().currentUser?.uid else {
            return nil
        }
        guard let receipeImage = receipeImage,
        let imageData = receipeImage.jpegData(compressionQuality: 0.7) else {
            createAlert(title: "Image Upload Failed", message: "Your Receipe Image could not be Uploaded.")
            return nil
        }
        
        let imageID = UUID().uuidString.lowercased().replacingOccurrences(of: "-", with: "_")
        let imageName = "\(imageID).jpg"
        let imagePath = "images/\(userId)/\(imageName)"
        
        let storageRef = Storage.storage().reference(withPath: imagePath)
        
        let metaData = StorageMetadata()
        metaData.contentType = "image/jpg"
        isUploading = true
        do {
            let _ = try await storageRef.putDataAsync(imageData, metadata: metaData) { progress in
                if let progress = progress {
                    let percentComplete = Float(progress.completedUnitCount / progress.totalUnitCount)
                    self.uploadProgress = percentComplete
                }
            }
            isUploading = false
            let downloadURL = try await storageRef.downloadURL()
            return downloadURL
        } catch {
            createAlert(title: "Image Upload Failed", message: "Your Receipe Image could not be Uploaded.")
            isUploading = false
            return nil
        }
    }
    
}
