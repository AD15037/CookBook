//
//  AddReceipeViewModel.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 19/10/25.
//

import Foundation
import SwiftUI

@Observable
class AddReceipeViewModel {
    
    var receipeName = ""
    var preparationTime = 0
    var instructions = ""
    var showImageOptions = false
    var showLibrary = false
    var displayedReceipeImage: Image?
    var showCamera = false
    
}
