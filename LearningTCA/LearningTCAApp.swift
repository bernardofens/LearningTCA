//
//  LearningTCAApp.swift
//  LearningTCA
//
//  Created by Bernardo Garcia Fensterseifer on 13/04/26.
//

import ComposableArchitecture
import SwiftUI

@main
struct LearningTCAApp: App {
    
    static let store = Store(initialState: AppFeature.State()) {
        AppFeature()
    }
    
    var body: some Scene {
        
        WindowGroup {
            AppView(store: LearningTCAApp.store)
        }
        
    }
}
