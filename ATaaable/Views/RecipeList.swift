//
//  RecipeList.swift
//  ATaaable
//
//  Created by Hélie Bern on 09/06/2026.
//

import SwiftUI
import SwiftData


struct RecipeList: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Recipe.name) private var recipes : [Recipe] = []
    
    @State private var recipeToEdit: Recipe?
    @State private var addRecipe = false
    

    

    var body: some View {
        NavigationStack {
            List {
                ForEach(recipes) { recipe in
                    NavigationLink{
                        RecipeView(recipe: recipe)
                    } label: {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(recipe.name.capitalized)
                                    .font(.headline)
                                HStack(alignment: .firstTextBaseline, spacing: 6) {
                                    Text("Ingrédients :")
                                    let preview = recipe.ingredients.prefix(3).joined(separator: ", ")
                                    let suffix = recipe.ingredients.count > 3 ? "..." : ""
                                    Text(preview + suffix)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            
                            Spacer()
                            
                            if let recipeImageData = recipe.imageData, let uiImage = UIImage(data: recipeImageData) {
                                
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
                                    .clipShape(RoundedRectangle(cornerRadius: 8))
                            }
                        }
                        .swipeActions{
                            Button(role: .destructive) {
                                context.delete(recipe)
                                try? context.save()
                            }
                            
                            Button {
                                recipeToEdit = recipe
                                
                                
                            } label: {
                                Image(systemName: "pencil")
                                Text("Edit")
                            }
                            .tint(.blue)
                            
                            
                        }
                    }
                }
                
                
            }
            .navigationTitle("Recettes 🍽️")
            .toolbar {
                Button {
                    addRecipe = true
                } label : {
                    Image(systemName: "plus")
                }
                .sheet(item: $recipeToEdit){ recipe in
                    AddView(recipe : recipe)
                }
                .sheet(isPresented: $addRecipe) {
                    AddView()
                }
                
                
            }
        }
        
    }
}

#Preview {
    RecipeList()
}
