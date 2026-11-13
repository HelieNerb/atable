//
//  Homepage.swift
//  ATaaable
//
//  Created by Hélie Bern on 09/06/2026.
//

import SwiftUI
import SwiftData

struct Homepage: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Recipe.name) private var recipes : [Recipe] = []
    
    
    var body: some View {
        NavigationStack{
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // Header
                    Text("Bonjour 👋")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                    
                    // Recette aléatoire mise en avant
                    if let featured = recipes.randomElement() {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("À cuisiner ce soir")
                                .font(.title2).bold()
                                .padding(.horizontal)
                            NavigationLink {
                                RecipeView(recipe: featured)
                            } label: {
                                FeaturedRecipeCard(recipe: featured)
                                    .padding(.horizontal)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    
                    // Ajoutées récemment
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Ajoutées récemment")
                            .font(.title2).bold()
                            .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            LazyHStack(spacing: 12) {
                                ForEach(recipes.sorted(by: { $0.dateAdded > $1.dateAdded }).prefix(5)) { recipe in
                                    
                                    NavigationLink {
                                        RecipeView(recipe: recipe)
                                    } label: {
                                        SmallRecipeCard(recipe: recipe)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal)
                        }
                        
                    }
                    
                    // Stats
                    HStack(spacing: 12) {
                        StatCard(value: "\(recipes.count)", label: "Recettes")
                        StatCard(value: "\(Set(recipes.flatMap(\.ingredients)).count)", label: "Ingrédients")
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
        }
        
        
    }
}

#Preview {
    Homepage()
}
