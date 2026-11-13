//
//  RecipeView.swift
//  ATaaable
//
//  Created by Hélie Bern on 12/06/2026.
//

import SwiftUI

struct RecipeView: View {
    @State private var editRecipe = false
    
    let recipe: Recipe
    
    
    
    var uiImage: UIImage {
        if let data = recipe.imageData, let image = UIImage(data: data) {
            return image
        }
        return UIImage(named: "dishPlaceholder")!
    }
    
    var body: some View {
        
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    ZStack(alignment: .bottom) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 300)
                            .clipped()
                        
                        
                        ZStack {
                            
                            Rectangle()
                                .fill(.clear)
                                .frame(maxWidth: .infinity)
                                .frame(maxHeight: 80)
                                .glassEffect(.regular, in: Rectangle())
                            
                            
                            Text(recipe.name.capitalized)
                                .font(.largeTitle.bold())
                            
                            
                        }
                        
                    }
                    
                    
                    VStack(alignment: .center, spacing: 8) {
                        
                        Text("Ingrédients : ")
                            .font(.title)
                            .fontWeight(.bold)
                            .padding(.top)
                        
                        let columns = [GridItem(.adaptive(minimum: 100, maximum: 200))]
                        
                        ScrollView{
                            LazyVGrid(columns: columns) {
                                ForEach(recipe.ingredients, id: \.self) { ingredient in
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 20)
                                            .fill(Color(.secondarySystemBackground))
                                        
                                        Text(ingredient.capitalized)
                                            .font(.headline)
                                            .padding()
                                        
                                    }
                                    
                                    
                                }
                            }
                            .padding()
                            
                            
                        }
                        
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
    
    let previewImageData = UIImage(named: "Placeholder")?.jpegData(compressionQuality: 0.8)
    let previewRecipe = Recipe(name: "Voltichou", ingredients: ["chien chaud", "amour", "or", "pleurs"], imageData: previewImageData)
    
    RecipeView(recipe: previewRecipe)
}
