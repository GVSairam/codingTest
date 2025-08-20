import XCTest
@testable import CountriesChallenge

class CountriesParserTests: XCTestCase {

    var parser: CountriesParser!

    override func setUp() {
        super.setUp()
        parser = CountriesParser()
    }

    override func tearDown() {
        parser = nil
        super.tearDown()
    }

    func testParseValidData() {
        // Given
        let validData = """
            [
                {
                    "name": "Country 1",
                    "capital": "Capital 1",
                    "code": "C1",
                    "region": "Region 1",
                    "flag": "🇦🇶",
                    "currency": {
                        "code": "CUR1",
                        "name": "Currency 1",
                        "symbol": "$"
                    },
                    "language": {
                        "code": "LANG1",
                        "name": "Language 1"
                    }
                },
                {
                    "name": "Country 2",
                    "capital": "Capital 2",
                    "code": "C2",
                    "region": "Region 2",
                    "flag": "🇦🇺",
                    "currency": {
                        "code": "CUR2",
                        "name": "Currency 2",
                        "symbol": "€"
                    },
                    "language": {
                        "code": "LANG2",
                        "name": "Language 2"
                    }
                }
            ]
            """.data(using: .utf8)

        // When
        let result = parser.parser(validData)

        // Then
        switch result {
        case .success(let countries):
            XCTAssertNotNil(countries)
            XCTAssertEqual(countries?.count, 2)
            XCTAssertEqual(countries?[0].name, "Country 1")
            XCTAssertEqual(countries?[0].capital, "Capital 1")
            XCTAssertEqual(countries?[0].code, "C1")
            XCTAssertEqual(countries?[0].region, "Region 1")
            XCTAssertEqual(countries?[0].flag, "🇦🇶")
            XCTAssertEqual(countries?[0].currency.code, "CUR1")
            XCTAssertEqual(countries?[0].currency.name, "Currency 1")
            XCTAssertEqual(countries?[0].currency.symbol, "$")
            XCTAssertEqual(countries?[0].language.code, "LANG1")
            XCTAssertEqual(countries?[0].language.name, "Language 1")
        case .failure:
            XCTFail("Parsing valid data should not result in failure")
        }
    }

    func testParseInvalidData() {
        // Given
        let invalidData = "Invalid Data".data(using: .utf8)

        // When
        let result = parser.parser(invalidData)

        // Then
        switch result {
        case .success(let countries):
            XCTAssertNil(countries)
        case .failure(let error):
            XCTAssertEqual(error as? CountriesParserError, CountriesParserError.decodingFailure)
        }
    }
}

