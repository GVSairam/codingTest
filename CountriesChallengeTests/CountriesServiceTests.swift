import XCTest
@testable import CountriesChallenge

class CountriesServiceTests: XCTestCase {

    // MARK: - Properties

    var service: CountriesService!

    // MARK: - Setup & Teardown

    override func setUpWithError() throws {
        try super.setUpWithError()
        service = CountriesService()
    }

    override func tearDownWithError() throws {
        service = nil
        try super.tearDownWithError()
    }

    // MARK: - Test Cases

    func testFetchCountriesSuccess() {
        // Given
        let expectation = XCTestExpectation(description: "Fetch countries successfully")

        // When
        do {
            try service.fetchCountries { result in
                // Then
                switch result {
                case .success(let countries):
                    XCTAssertFalse(countries.isEmpty, "Countries list should not be empty")
                    expectation.fulfill()
                case .failure(let error):
                    XCTFail("Fetching countries failed with error: \(error)")
                }
            }
        } catch {
            XCTFail("Fetching countries threw an unexpected error: \(error)")
        }

        wait(for: [expectation], timeout: 5.0)
    }

    func testFetchCountriesFailure() {
        // Given
        let invalidURLString = "invalidURL"
        let invalidService = CountriesService(urlString: invalidURLString)
        let expectation = XCTestExpectation(description: "Fetch countries should fail")

        // When
        do {
            try invalidService.fetchCountries { result in
                // Then
                switch result {
                case .success:
                    XCTFail("Fetching countries should have failed with an invalid URL")
                case .failure(let error):
                    XCTAssertNotNil(error, "Error should not be nil")
                    expectation.fulfill()
                }
            }
        } catch {
            XCTFail("Fetching countries threw an unexpected error: \(error)")
        }

        wait(for: [expectation], timeout: 5.0)
    }
}

