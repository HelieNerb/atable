//
//  recipeClass.swift
//  ATaaable
//
//  Created by Hélie Bern on 09/06/2026.
//

import Foundation
import SwiftData


@Model
final class Recipe {
    var id: UUID
    var name: String
    var ingredients: [String]
    var imageData: Data?

    init(id: UUID = UUID(),
         name: String,
         ingredients: [String], imageData: Data? = nil){
        self.id = id
        self.name = name
        self.ingredients = ingredients
        self.imageData = imageData
    }
}
