//
//  SearchView.swift
//  Main Assessment 2
//
//  Created by Netaxis on 08/08/25.
//

import SwiftUI
import SwiftUI

struct SearchView: View {
    @EnvironmentObject var viewModel : ImageViewModel
    @State private var searchText = ""
    let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var filtered: [ImageItem] {
        if searchText.isEmpty {
            return viewModel.images
        }
        return viewModel.images.filter { $0.category.lowercased().contains(searchText.lowercased()) }
    }

    var body: some View {
        NavigationView {
            ZStack{
                LinearGradient(colors: [Color.background, Color.heading], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea(.all)
                VStack {
                    ZStack{
                        TextField("Search", text: $searchText)
                            .padding(.horizontal, 50)
                            .padding(7)
                            .background(Color("headingColor"))
                            .cornerRadius(29)
                            .padding()
                            .padding(.top, -30)
                        Image(systemName: "magnifyingglass")
                            .frame(width: 20, height: 20)
                            .foregroundColor(.black)
                            .padding(.trailing, 290)
                            .padding(.bottom, 30)
                    }
                    
                    
                    ScrollView {
                        if  filtered.isEmpty {
                            VStack {
                                Spacer()
                                Text("There is no Images On This Category!")
                                    .font(.system(size: 25, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)
                                Spacer()
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                        } else {
                            LazyVGrid(columns: columns, spacing: 10) {
                                ForEach(filtered) { image in
                                    Image(image.name)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: 150)
                                        .clipped()
                                }
                            }
                            .padding()
                        }
                    }
                }
                .navigationTitle("Search")
            }
        }
    }
}

#Preview{
    SearchView()
}
