import XCTest
@testable import CountriesChallenge

class CountriesViewControllerTests: XCTestCase {
    var viewController: CountriesViewController!

    override func setUp() {
        super.setUp()
        viewController = CountriesViewController()
        // Load the view hierarchy if needed
        _ = viewController.view
    }

    override func tearDown() {
        viewController = nil
        super.tearDown()
    }

    func testTableViewNotNil() {
        XCTAssertNotNil(viewController.tableView, "Table view should not be nil")
    }

    func testTableViewDataSource() {
        XCTAssertNotNil(viewController.tableView.dataSource, "Table view data source should be set")
        XCTAssertTrue(viewController.tableView.dataSource is CountriesViewController, "Table view data source should be the view controller")
    }

    func testTableViewDelegate() {
        XCTAssertNotNil(viewController.tableView.delegate, "Table view delegate should be set")
        XCTAssertTrue(viewController.tableView.delegate is CountriesViewController, "Table view delegate should be the view controller")
    }

    func testActivityIndicatorNotNil() {
        XCTAssertNotNil(viewController.activityIndicator, "Activity indicator should not be nil")
    }

    func testRefreshControlNotNil() {
        XCTAssertNotNil(viewController.refreshControl, "Refresh control should not be nil")
    }

    func testIsSearchBarEmpty() {
        XCTAssertTrue(viewController.isSearchBarEmpty, "Search bar should be empty initially")
    }

    func testIsFiltering() {
        XCTAssertFalse(viewController.isFiltering, "Filtering should be false initially")
    }

    func testFilteringWithSearchText() {
        // Given
        let searchController = UISearchController()
        searchController.searchBar.text = "test"
        viewController.searchController = searchController

        // When
        let isFiltering = viewController.isFiltering

        // Then
        XCTAssertTrue(isFiltering, "Filtering should be true when search bar is not empty")
    }

}

