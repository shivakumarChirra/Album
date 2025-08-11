//
//  Main_Assessment_2App.swift
//  Main Assessment 2
//
//  Created by Netaxis on 11/08/25.
//

import SwiftUI
import CoreData

@main
struct Main_Assessment_2App: App {
    let persistenceController = PersistenceController.shared
    
    @StateObject var viewModel = ImageViewModel()
    
    var body: some Scene {
        WindowGroup {
            MainView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject(viewModel)
        }
    }
}

