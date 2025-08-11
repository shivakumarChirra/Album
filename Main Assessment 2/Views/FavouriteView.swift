//
//  FavourateView.swift
//  sample Assessment 2
//
//  Created by Netaxis on 08/08/25.
//

import SwiftUI
import CoreData


struct FavoritesView: View {
    
    @EnvironmentObject var viewModel : ImageViewModel
    
    let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var favorites: [ImageItem] {
        viewModel.images.filter { $0.isFavorite }
    }
    

    var body: some View {
        NavigationView {
            ZStack{
                LinearGradient(colors: [Color.background, Color.heading], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea(.all)
                
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 10) {
                        ForEach(favorites) { image in
                            Image(image.name)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 150)
                                .clipped()
                        }
                    }
                    .padding()
                }
                .navigationTitle("Favorites")
            }
        }
    }
}

#Preview{
    FavoritesView()
}
