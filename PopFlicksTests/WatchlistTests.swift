//
//  WatchlistTests.swift
//  PopFlicks
//
//  Created by Phycom on 23/04/26.
//

import XCTest

final class WatchlistTests: XCTestCase {

    func test_add_and_remove_watchlist() {

        let store = FakeWatchlistStore()

        store.add(id: 1)
        XCTAssertTrue(store.contains(id: 1))

        store.remove(id: 1)
        XCTAssertFalse(store.contains(id: 1))
    }
}

final class FakeWatchlistStore {

    private var items: [Int] = []

    func add(id: Int) {
        items.append(id)
    }

    func remove(id: Int) {
        items.removeAll { $0 == id }
    }

    func contains(id: Int) -> Bool {
        items.contains(id)
    }
}
