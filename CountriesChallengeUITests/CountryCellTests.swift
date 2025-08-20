import XCTest
@testable import CountriesChallenge

class CountryCellTests: XCTestCase {
    var cell: CountryCell!

    override func setUp() {
        super.setUp()
        cell = CountryCell(style: .default, reuseIdentifier: CountryCell.identifier)
    }

    override func tearDown() {
        cell = nil
        super.tearDown()
    }

    func testCellConfiguration() {
        let country = Country(capital: "Test Capital", code: "TC", currency: Currency(code: "TCC", name: "Test Currency", symbol: "$"), flag: "🇹🇷", language: Language(code: "TCL", name: "Test Language"), name: "Test Country", region: "Test Region")
        cell.configure(country: country)

        XCTAssertEqual(cell.nameAndRegionLabel.text, "Test Country, Test Region", "Name and region label should be set correctly")
        XCTAssertEqual(cell.codeLabel.text, "TC", "Code label should be set correctly")
        XCTAssertEqual(cell.capitalLabel.text, "Test Capital", "Capital label should be set correctly")
    }

func testCellInitialization() {
    XCTAssertNotNil(cell, "Cell should not be nil after initialization")
    XCTAssertEqual(cell.nameAndRegionLabel.text, "", "Name and region label should be empty initially")
    XCTAssertEqual(cell.codeLabel.text, "", "Code label should be empty initially")
    XCTAssertEqual(cell.capitalLabel.text, "", "Capital label should be empty initially")
}

func testCellReuseIdentifier() {
    XCTAssertEqual(CountryCell.identifier, "CountryCell", "Cell reuse identifier should be correct")
}

func testCellSubviews() {
    XCTAssertTrue(cell.contentView.subviews.contains(cell.mainStackView), "Main stack view should be added to content view")
    XCTAssertTrue(cell.mainStackView.arrangedSubviews.contains(cell.firstLineStack), "First line stack view should be added to main stack view")
    XCTAssertTrue(cell.mainStackView.arrangedSubviews.contains(cell.secondLineStack), "Second line stack view should be added to main stack view")
    XCTAssertTrue(cell.firstLineStack.arrangedSubviews.contains(cell.nameAndRegionLabel), "Name and region label should be added to first line stack view")
    XCTAssertTrue(cell.firstLineStack.arrangedSubviews.contains(cell.codeLabel), "Code label should be added to first line stack view")
    XCTAssertTrue(cell.secondLineStack.arrangedSubviews.contains(cell.capitalLabel), "Capital label should be added to second line stack view")
}

func testCellAutoLayout() {
    XCTAssertNotNil(cell.mainStackView.constraints.first { $0.firstAnchor == cell.contentView.leadingAnchor && $0.constant == Constants.insets.left }, "Main stack view leading constraint should be set correctly")
    XCTAssertNotNil(cell.mainStackView.constraints.first { $0.firstAnchor == cell.contentView.topAnchor && $0.constant == Constants.insets.top }, "Main stack view top constraint should be set correctly")
    XCTAssertNotNil(cell.mainStackView.constraints.first { $0.firstAnchor == cell.contentView.trailingAnchor && $0.constant == Constants.insets.right }, "Main stack view trailing constraint should be set correctly")
    XCTAssertNotNil(cell.mainStackView.constraints.first { $0.firstAnchor == cell.contentView.bottomAnchor && $0.constant == Constants.insets.bottom }, "Main stack view bottom constraint should be set correctly")
}

func testCellReuse() {
    let reusedCell = CountryCell(style: .default, reuseIdentifier: CountryCell.identifier)
    XCTAssertEqual(reusedCell.identifier, cell.identifier, "Cell should be reusable with correct reuse identifier")
}

}

