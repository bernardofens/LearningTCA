//
//  Counter.swift
//  LearningTCATests
//
//  Created by Bernardo Garcia Fensterseifer on 14/04/26.
//

@testable import LearningTCA
import ComposableArchitecture
import XCTest

@MainActor
final class CounterFeatureTests: XCTestCase {
     
    // MARK: - Counter
    func testCounter() async {

        let store = TestStore(initialState: CounterFeature.State()) {
            CounterFeature()
        }

        await store.send(.incrementButtonTapped) {
            $0.count = 1
        }
        await store.send(.decrementButtonTapped) {
            $0.count = 0
        }
    }

    // MARK: - Timer
    func testTimer() async {

        let clock = TestClock()

        let store = TestStore(initialState: CounterFeature.State()) {
            CounterFeature()
        } withDependencies: {
            $0.continuousClock = clock
        }

        await store.send(.toggleTimerButtonTapped) {
            $0.isTimerRunning = true
        }

        await clock.advance(by: .seconds(1))

        await store.receive(\.timerTick) {
            $0.count = 1
        }

        await store.send(.toggleTimerButtonTapped) {
            $0.isTimerRunning = false
        }

    }

    // MARK: - NetworkRequests (side effects)
    func testNumberFact() async {

        let store = TestStore(initialState: CounterFeature.State()) {
            CounterFeature()
        } withDependencies: {
            /// numberFact assures the test is deterministic
            $0.numberFact.fetch = { "\($0) is a good number." }
        }

        /// emulates the user tapping the button
        await store.send(.factButtonTapped) {
            $0.isLoading = true
        }

        await store.receive(\.factResponse) {
            $0.isLoading = false
            $0.fact = "0 is a good number."
        }



    }
    
}
