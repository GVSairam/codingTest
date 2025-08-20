import XCTest
@testable import CountriesChallenge

class CountryDetailViewControllerTests: XCTestCase {
    var viewController: CountryDetailViewController!
    let testCountry = Country(capital: "Test Capital", code: "TC", currency: Currency(code: "TCC", name: "Test Currency", symbol: "$"), flag: "🇹🇷", language: Language(code: "TCL", name: "Test Language"), name: "Test Country", region: "Test Region")

    override func setUp() {
        super.setUp()
        viewController = CountryDetailViewController(country: testCountry)
        // Load the view hierarchy if needed
        _ = viewController.view
    }

    override func tearDown() {
        viewController = nil
        super.tearDown()
    }

    func testMainStackViewNotNil() {
        XCTAssertNotNil(viewController.mainStackView, "Main stack view should not be nil")
    }

    func testFirstLineStackNotNil() {
        XCTAssertNotNil(viewController.firstLineStack, "First line stack should not be nil")
    }

    func testSecondLineStackNotNil() {
        XCTAssertNotNil(viewController.secondLineStack, "Second line stack should not be nil")
    }

    func testNameAndRegionLabelNotNil() {
        XCTAssertNotNil(viewController.nameAndRegionLabel, "Name and region label should not be nil")
    }

    func testCodeLabelNotNil() {
        XCTAssertNotNil(viewController.codeLabel, "Code label should not be nil")
    }

    func testCapitalLabelNotNil() {
        XCTAssertNotNil(viewController.capitalLabel, "Capital label should not be nil")
    }

    func testTitle() {
        XCTAssertEqual(viewController.title, testCountry.name, "View controller title should be set to country name")
    }

    func testConfigureViews() {
        XCTAssertEqual(viewController.nameAndRegionLabel.text, "Test Country, Test Region", "Name and region label should be configured correctly")
        XCTAssertEqual(viewController.codeLabel.text, "TC", "Code label should be configured correctly")
        XCTAssertEqual(viewController.capitalLabel.text, "Test Capital", "Capital label should be configured correctly")
    }

}

