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
    
    func addReceipe() async {
        guard let userId = Auth.auth().currentUser?.uid else {
            return
        }
        guard receipeName.count >= 2 else {
            return
        }
        guard instructions.count >= 5 else {
            return
        }
        guard preparationTime != 0 else {
            return
        }
        guard let imageURL = await upload() else {
            return
        }
        isLoading = true
        let ref = Firestore.firestore().collection("receipes").document()
        let receipe = Receipe(id: ref.documentID, name: receipeName, image: imageURL.absoluteString, instructions: instructions, time: preparationTime, userId: userId)
        do {
            try Firestore.firestore().collection("receipes").document(ref.documentID).setData(from: receipe) { error in
                if let error = error {
                    print(error.localizedDescription)
                }
                self.isLoading = false
            }
        } catch {
            isLoading = false
        }
    }
    
    func upload() async -> URL? {
        //We have to specify the folders(Path) where we want to store our Image
        //Example :- images/userId/image.jpg
        
        guard let userId = Auth.auth().currentUser?.uid else {
            return nil
        }
        guard let receipeImage = receipeImage,
        let imageData = receipeImage.jpegData(compressionQuality: 0.7) else {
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
            isUploading = false
            return nil
        }
    }
    
}
