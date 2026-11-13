//
//  FeaturedRecipeCard.swift
//  ATaaable
//
//  Created by Hélie Bern on 12/06/2026.
//

import SwiftUI

struct FeaturedRecipeCard: View {
    let recipe: Recipe
    
    var body: some View {
        RoundedRectangle(cornerRadius: 24)
            .fill(Color(.secondarySystemBackground))
            .frame(maxWidth: .infinity)
            .frame(height: 220)
            .overlay {
                if let data = recipe.imageData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .clipped()
                } else {
                    Image(systemName: "fork.knife")
                        .font(.system(size: 60))
                        .foregroundStyle(.secondary)
                }
            }
            .overlay {
                LinearGradient(
                    colors: [.clear, .black.opacity(0.7)],
                    startPoint: .center,
                    endPoint: .bottom
                )
            }
            .overlay(alignment: .bottomLeading) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(recipe.name)
                        .font(.title2).bold()
                        .foregroundStyle(.white)
                    
                    Text("\(recipe.ingredients.count) ingrédients")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))
                }
                .padding()
            }
            .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

#Preview {
    let previewRecipe = Recipe(name: "Salade de tomate", ingredients: ["Salade", "Tomate", "Burrata", "Pain"])
    
    FeaturedRecipeCard(recipe: previewRecipe)
}
