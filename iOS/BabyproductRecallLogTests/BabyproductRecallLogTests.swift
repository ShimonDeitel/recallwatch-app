import XCTest
@testable import BabyproductRecallLog

@MainActor
final class BabyproductRecallLogTests: XCTestCase {
    var store: Store!

    override func setUp() {
        super.setUp()
        store = Store()
        store.items = []
        store.save()
    }

    func testAddItem() {
        let item = Product(productName: "Test", modelNumber: "Note")
        store.add(item)
        XCTAssertEqual(store.items.count, 1)
    }

    func testAddInsertsAtFront() {
        store.add(Product(productName: "First", modelNumber: ""))
        store.add(Product(productName: "Second", modelNumber: ""))
        XCTAssertEqual(store.items.first?.productName, "Second")
    }

    func testDeleteItem() {
        let item = Product(productName: "ToDelete", modelNumber: "")
        store.add(item)
        store.delete(item)
        XCTAssertTrue(store.items.isEmpty)
    }

    func testDeleteAtOffsets() {
        store.add(Product(productName: "A", modelNumber: ""))
        store.add(Product(productName: "B", modelNumber: ""))
        store.delete(at: IndexSet(integer: 0))
        XCTAssertEqual(store.items.count, 1)
    }

    func testFreeLimitAllowsAdding() {
        for i in 0..<Store.freeLimit {
            store.add(Product(productName: "Item \(i)", modelNumber: ""))
        }
        XCTAssertEqual(store.items.count, Store.freeLimit)
        XCTAssertFalse(store.canAddMore)
    }

    func testCanAddMoreWhenUnderLimit() {
        store.add(Product(productName: "One", modelNumber: ""))
        XCTAssertTrue(store.canAddMore)
    }

    func testProBypassesLimit() {
        store.isPro = true
        for i in 0..<(Store.freeLimit + 5) {
            store.add(Product(productName: "Item \(i)", modelNumber: ""))
        }
        XCTAssertTrue(store.canAddMore)
    }

    func testUpdateItem() {
        var item = Product(productName: "Original", modelNumber: "")
        store.add(item)
        item.productName = "Updated"
        store.update(item)
        XCTAssertEqual(store.items.first?.productName, "Updated")
    }
}
