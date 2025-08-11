//
//  NoteeEditView.swift
//  sample Assessment 2
//
//  Created by Netaxis on 08/08/25.
//


import SwiftUI
import CoreData

struct ImageSelectView: View {
    
    @EnvironmentObject var viewModel: ImageViewModel
    @Environment(\.dismiss) var dismiss
    let categories = ["Landscape", "Portrait", "Travel", "Education", "Shoping"]
    @State private var selectedCategory = "Travel"
    let images = ["landscape1", "landscape2", "Landscape3", "landscape4",
                  "portrait1", "portrait2", "portrait3", "education1",
                  "education2","shoping1", "shoping2",
                  "travel5", "travel6", "travel2", "travel8", "travel9", "travel1"
                    ]

    let columns = [GridItem(.fixed(250)), GridItem(.fixed(250))]

    var filteredImages: [String] {
       images.filter { $0.lowercased().contains(selectedCategory.lowercased()) }
    }

    var body: some View {
        ZStack{
            LinearGradient(colors: [Color.background, Color.heading], startPoint: .top, endPoint: .bottom).ignoresSafeArea(.all)
            
            VStack {
                Picker("Category", selection: $selectedCategory) {
                    ForEach(categories, id: \.self) { category in
                        Text(category)
                    }
                }
                .pickerStyle(.automatic)
                .padding()
                
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 10) {
                        ForEach(filteredImages, id: \.self) { imageName in
                            Image(imageName)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 150)
                                .clipped()
                                .onTapGesture {
                                    viewModel.addImage(name: imageName, category: selectedCategory)
                                    viewModel.save()
                                    dismiss()
                                }
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }
        }
    }
}

#Preview{
    ImageSelectView(viewModel: .init())
}

