//
//  HomeViewModelTests.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import XCTest
@testable import PopFlicks

final class HomeViewModelTests: XCTestCase {

    func test_initial_state_is_empty() {

        let viewModel = HomeViewModel()

        XCTAssertEqual(viewModel.movies.count, 0)
    }
    
    func test_loading_state_sequence() {

        let viewModel = HomeViewModel()

        var states: [Bool] = []

        let expectation = XCTestExpectation(description: "States received")
        expectation.expectedFulfillmentCount = 2

        viewModel.onLoadingStateChange = { isLoading in
            states.append(isLoading)
            expectation.fulfill()
        }

        viewModel.fetchMovies()

        wait(for: [expectation], timeout: 2.0)

        XCTAssertEqual(states.first, true)
    }
}
