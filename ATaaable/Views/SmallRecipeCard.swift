//
//  SmallRecipeCard.swift
//  ATaaable
//
//  Created by Hélie Bern on 12/06/2026.
//

import SwiftUI

struct SmallRecipeCard: View {
    let recipe: Recipe
    
    var body: some View {
        RoundedRectangle(cornerRadius: 18)
            .fill(Color(.secondarySystemBackground))
            .frame(width: 150, height: 150)
            .overlay {
                if let data = recipe.imageData, let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 150, height: 150)
                            .clipped()
                    } else {
                        Image(systemName: "fork.knife")
                            .font(.system(size: 30))
                            .foregroundStyle(.secondary)
                    }
            }
            .overlay(alignment: .bottomLeading) {
                LinearGradient(
                    colors: [.clear, .black.opacity(0.7)],
                    startPoint: .center,
                    endPoint: .bottom
                )
            }
            .overlay(alignment: .bottomLeading) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(recipe.name)
                        .font(.subheadline).bold()
                        .foregroundStyle(.white)
                        .lineLimit(2)
                    
                    Text(recipe.dateAdded.formatted(.relative(presentation: .named)))
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.8))
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 10)
            }
            .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

#Preview {
    let previewRecipe = Recipe(name: "Salade de tomate", ingredients: ["Salade", "Tomate", "Burrata", "Pain"])
    
    SmallRecipeCard(recipe: previewRecipe)
}
