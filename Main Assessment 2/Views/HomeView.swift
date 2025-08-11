//
//  ContentView.swift
//  Main Assessment 2
//
//  Created by Netaxis on 11/08/25.
//
//

import SwiftUI

struct HomeView: View {
    
    @EnvironmentObject var viewModel : ImageViewModel
    @State private var showImageSelect = false
    
    let columns = [GridItem(.fixed(200)), GridItem(.fixed(200))]

    var body: some View {
       
        NavigationView {
            ZStack{
                LinearGradient(colors: [Color.background, Color.heading], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea(.all)
                VStack{
                   
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 10) {
                        ForEach(viewModel.images) { image in
                            VStack {
                                Image(image.name)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 150)
                                    .clipped()
                                HStack{
                                    Spacer()
                                    Button(action: {
                                        viewModel.toggleFavorite(for: image)
                                    }) {
                                        Image(systemName: image.isFavorite ? "star.fill" : "star")
                                            .foregroundColor(.yellow)
                                    }
                                    Spacer()
                                    Button(action: {
                                        viewModel.deleteImage(for: image)
                                    }) {
                                        Image(systemName: "trash")
                                            .foregroundColor(.red)
                                    }
                                    Spacer()
                                }
                            }
                        }
                    } .padding(.horizontal)
                 
                }
               
            .scrollContentBackground(.hidden)
        }.navigationTitle("Album")
        } .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
               floatbutton()
            }
        }
        }

}

    fileprivate func floatbutton() -> some View {
            VStack{
                NavigationLink {
                    ImageSelectView()
                } label: {
                    Text("+")
                        .padding(.bottom, 4)
                        .padding(.vertical, 3)
                        .foregroundStyle(Color.white)
                        .font(.system(size: 50, weight: .bold))
                        .background(Color.mint, in : .circle)
                       
                }
                
            }
            
           
        }
    
}

#Preview{
    HomeView()
}
