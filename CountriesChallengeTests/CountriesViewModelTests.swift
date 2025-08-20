import XCTest
@testable import CountriesChallenge

class CountriesViewModelTests: XCTestCase {
    var viewModel: CountriesViewModel!
    let testCountry1 = Country(capital: "Test Capital 1", code: "TC1", currency: Currency(code: "TCC1", name: "Test Currency 1", symbol: "$"), flag: "🇹🇷", language: Language(code: "TCL1", name: "Test Language 1"), name: "Test Country 1", region: "Test Region 1")
    let testCountry2 = Country(capital: "Test Capital 2", code: "TC2", currency: Currency(code: "TCC2", name: "Test Currency 2", symbol: "$"), flag: "🇺🇸", language: Language(code: "TCL2", name: "Test Language 2"), name: "Test Country 2", region: "Test Region 2")

    override func setUp() {
        super.setUp()
        viewModel = CountriesViewModel()
    }

    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }

    func testRefreshCountriesSuccess() {
        // Stub the service to return countries
        let serviceStub = CountriesServiceStub(countries: [testCountry1, testCountry2], error: nil)
        viewModel.service = serviceStub

        viewModel.refreshCountries()

        // Ensure that countriesSubject is updated with the correct countries
        XCTAssertEqual(viewModel.countriesSubject.value.count, 2, "ViewModel should contain 2 countries after refreshing")
        XCTAssertEqual(viewModel.countriesSubject.value[0].name, "Test Country 1", "First country should have correct name")
        XCTAssertEqual(viewModel.countriesSubject.value[1].name, "Test Country 2", "Second country should have correct name")
    }

    func testRefreshCountriesFailure() {
        // Stub the service to throw an error
        let serviceStub = CountriesServiceStub(countries: [], error: CountriesServiceError.failure(NSError(domain: "Test", code: 500, userInfo: nil)))
        viewModel.service = serviceStub

        viewModel.refreshCountries()

        // Ensure that errorSubject is updated with the correct error
        XCTAssertNotNil(viewModel.errorSubject.value, "ViewModel should contain an error after refreshing")
    }

    // Mock service for testing purposes
    class CountriesServiceStub: CountriesServiceProtocol {
        var countries: [Country]
        var error: Error?

        init(countries: [Country], error: Error?) {
            self.countries = countries
            self.error = error
        }

        func fetchCountries() async throws -> [Country] {
            if let error = error {
                throw error
            }
            return countries
        }
    }
}

