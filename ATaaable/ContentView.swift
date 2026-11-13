//
//  ContentView.swift
//  ATaaable
//
//  Created by Hélie Bern on 09/06/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Accueil", systemImage: "house") {
                Homepage()
            }
            Tab("Recettes", systemImage: "fork.knife") {
                RecipeList()
            }
        }
    }
}


#Preview {
    ContentView()
}
