//
//  AddView.swift
//  ATaaable
//
//  Created by Hélie Bern on 09/06/2026.
//

import SwiftUI
import SwiftData
import PhotosUI

struct AddView: View {
    let recipe: Recipe?
    
    @State var recipeName: String
    @State var ingredients: [String]
    @State private var ingredient: String = ""
    @State private var id: UUID?
    @State private var imageData: Data?
    @State private var selectedPhoto: PhotosPickerItem? = nil

    @FocusState private var isIngredientFieldFocused: Bool
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    
    @Query(sort: \Recipe.name) private var recipes: [Recipe]
    
    private var dateAdded: Date {
        recipe?.dateAdded ?? Date()
    }

    
    init(recipe: Recipe? = nil ) {
        self.recipe = recipe
        _recipeName = State(initialValue: recipe?.name ?? "")
        _ingredients = State(initialValue: recipe?.ingredients ?? [])
        _id = State(initialValue: recipe?.id)
        _imageData = State(initialValue: recipe?.imageData)
        
    }
    
    var body: some View {
        NavigationStack{
            Form {
                Section("Nom de la recette"){
                    VStack(alignment:.leading){
                        TextField("Recette", text: $recipeName)
                    }
                }
                Section("Ingrédients") {
                    
                    List{
                        ForEach(ingredients.enumerated(), id: \.offset) { index, ingredient in
                            TextField("Ingrédient", text: $ingredients[index])
                                .onChange(of: ingredients[index]) {
                                    if ingredients[index].isEmpty {
                                        ingredients.remove(at: index)
                                    }
                                }
                                
                        }
                        .onDelete {indexSet in
                            ingredients.remove(atOffsets: indexSet)
                        }
                    }
                    
                    
                    HStack {
                        
                        TextField("Ingrédient", text: $ingredient)
                            .focused($isIngredientFieldFocused)
                            .onSubmit {
                                if !ingredient.isEmpty {
                                    ingredients.append(ingredient)
                                    ingredient = ""
                                    
                                    isIngredientFieldFocused = true
                                }
                            }

                        
                        Spacer()
                        Button("Ajouter") {
                            if !ingredient.isEmpty {
                                ingredients.append(ingredient)
                                ingredient = ""
                            }
                        }
                        .buttonStyle(.glass)
                        .disabled(ingredient.isEmpty)
                        
                        
                    }
                }
                
                Section("Ajouter une image") {
                    
                    if let photo = imageData, let uiImage = UIImage(data: photo) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 150, height: 150)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .clipped()
                    }
                    
                    PhotosPicker(selection: $selectedPhoto, matching: .images) {
                        HStack{
                            Image(systemName: "photo")
                            Text("Choisir une photo")
                        }
                    }
                    .onChange(of: selectedPhoto) {
                        Task {
                            if let data = try? await selectedPhoto?.loadTransferable(type: Data.self) {
                                imageData = data
                            }
                        }
                    }
                }
            
            }
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        
                        let newRecipe: Recipe = Recipe(id: id ?? UUID(), name: recipeName, ingredients: ingredients, imageData: imageData, dateAdded: dateAdded)
                        
                        if let recipeToEdit = recipe {
                            context.delete(recipeToEdit)
                        }
                        
                        context.insert(newRecipe)
                        try? context.save()
                        dismiss()
                        
                        
                    } label : {
                        Image(systemName: "checkmark")
                    }
                    .buttonStyle(.glassProminent)
                    .disabled(recipeName.isEmpty)
                }
                ToolbarItem(placement:.cancellationAction){
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                    
                }
            }
        }
        .navigationTitle("Ajouter une recette")
    }
}


#Preview {
    AddView()
}
