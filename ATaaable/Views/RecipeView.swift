//
//  RecipeView.swift
//  ATaaable
//
//  Created by Hélie Bern on 12/06/2026.
//

import SwiftUI

struct RecipeView: View {
    @State private var editRecipe = false
    @State private var ingredientEmojis: [String : String] = [:]
    
    let recipe: Recipe
    
    
    
    
    
    var body: some View {
        
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    ZStack(alignment: .bottom) {
                        if let data = recipe.imageData, let image = UIImage(data: data){
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFill()
                                .frame(height: 300)
                                .clipped()
                        } else {
                            
                            Rectangle()
                                .fill(Color(.secondarySystemBackground))
                                .frame(height: 300)
                            Image(systemName: "fork.knife")
                                .font(.system(size: 60))
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                        }
                        ZStack(alignment: .bottom) {
                            
                            LinearGradient(
                                colors: [.clear, .black.opacity(0.7)],
                                startPoint: .center,
                                endPoint: .bottom
                            )
                            
                            
                            Text(recipe.name.capitalized)
                                .font(.largeTitle.bold())
                                .padding()
                                .foregroundStyle(Color(.white))
                            
                            
                        }
                        
                    }
                    
                    
                    VStack(alignment: .center, spacing: 8) {
                        
                        Text("Ingrédients : ")
                            .font(.title)
                            .fontWeight(.bold)
                            .padding(.top)
                        
                        let columns = [GridItem(.flexible()), GridItem(.flexible())]
                        
                        ScrollView{
                            LazyVGrid(columns: columns) {
                                ForEach(recipe.ingredients, id: \.self) { ingredient in
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 20)
                                            .fill(Color(.secondarySystemBackground))
                                        
                                        
                                        Text((ingredientEmojis[ingredient] ?? "⏳") + ingredient.capitalized)
                                            .font(.headline)
                                            .padding()
                                        
                                    }
                                    
                                    
                                }
                            }
                            .padding(.horizontal)
                            .task {
                                await withTaskGroup(of: (String, String).self) { group in
                                    for ingredient in recipe.ingredients {
                                        group.addTask {
                                            let emoji = await IngredientEmojiService().emoji(for: ingredient)
                                            return (ingredient, emoji)
                                        }
                                    }
                                    for await (ingredient, emoji) in group {
                                        ingredientEmojis[ingredient] = emoji
                                    }
                                }
                            }
                            
                        }
                        .padding()
                        
                        Text("Recette ajoutée le " + recipe.dateAdded.formatted(date: .long, time: .omitted))
                            .font(.footnote)
                        
                    }
                    
                }
                
                
            }
            .ignoresSafeArea(edges: .top)
            .toolbar {
                Button {
                    editRecipe = true
                } label: {
                    Image(systemName: "pencil")
                }
                .sheet(isPresented: $editRecipe) {
                    AddView(recipe: recipe)
                }
            }
        }
        
    }
    
}

#Preview {
    let previewRecipe = Recipe(name: "Salade de tomate", ingredients: ["Salade", "Tomate", "Burrata", "Pain"])
    
    RecipeView(recipe: previewRecipe)
}
