//
//  NumberFactClient.swift
//  LearningTCA
//
//  Created by Bernardo Garcia Fensterseifer on 14/04/26.
//

import ComposableArchitecture
import Foundation


struct NumberFactClient {
    
    var fetch: (Int) async throws -> String
    
}

// MARK: Register our dependency with the library
extension NumberFactClient: DependencyKey {
    
    /// 1) conform the client to the DependencyKey protocol
    static let liveValue = Self(
        fetch: { number in
            let (data, _) = try await URLSession.shared
                .data(from: URL(string: "http://number-trivia.com/\(number)")!)
            return String(decoding: data, as: UTF8.self)
        }
    )
    
}

/// 2) registering the dependency with the library is to add a computed property to DependencyValues with a getter and a setter
extension DependencyValues {
    
    var numberFact: NumberFactClient {
        
        get { self[NumberFactClient.self] }
        set { self[NumberFactClient.self] = newValue }
        
    }
    
}
