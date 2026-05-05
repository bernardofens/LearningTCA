//
//  AppFeature.swift
//  LearningTCA
//
//  Created by Bernardo Garcia Fensterseifer on 14/04/26.
//

import ComposableArchitecture
import SwiftUI


struct AppView: View {
    
    /// instead of:
    // let store1: StoreOf<CounterFeature>
    // let store2: StoreOf<CounterFeature>
    
    /// let's do:
    let store: StoreOf<AppFeature>
    
    var body: some View {
        
        TabView {
            
            CounterView(store: store.scope(state: \.tab1, action: \.tab1))
                .tabItem {
                    Text("Counter 1")
                }
            
            CounterView(store: store.scope(state: \.tab2, action: \.tab2))
                .tabItem {
                    Text("Counter 2")
                }
            
        }
        
    }
    
}

#Preview {
  AppView(
    store: Store(initialState: AppFeature.State()) {
      AppFeature()
    }
  )
}
