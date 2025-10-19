//
//  AddReceipeViewModel.swift
//  CookBook
//
//  Created by Atharv Dwivedi on 19/10/25.
//

import Foundation

class AddReceipeViewModel: ObservableObject {
    
    @Published var receipeName = ""
    @Published var preparationTime = 0
    @Published var instructions = ""
    
}
