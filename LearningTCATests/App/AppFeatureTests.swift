//
//  AppFeatureTests.swift
//  LearningTCA
//
//  Created by Bernardo Garcia Fensterseifer on 14/04/26.
//

@testable import LearningTCA
import ComposableArchitecture
import XCTest


@MainActor
final class AppFeatureTests: XCTestCase {
    
    // MARK: Tab1
    func testIncrementInFirstTab() async {
        
        /// inicializa store mockado (TestStore)
        let store = TestStore(initialState: AppFeature.State()) {
            AppFeature()
        }
        
        /// testa ações (user actions)
        await store.send(\.tab1.incrementButtonTapped) {
            /// testa como o estado dessas ações muda ao ocorrerem
            $0.tab1.count = 1
        }
        
        
    }
    
}
