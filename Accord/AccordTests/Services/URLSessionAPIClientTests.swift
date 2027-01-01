//
//  URLSessionAPIClientTests.swift
//  AccordTests
//
//  Created by Dayô Araújo on 01/01/27.
//

import XCTest
@testable import Accord

final class URLSessionAPIClientTests: XCTestCase {

    private let sut = URLSessionAPIClient(
        baseURL: URL(string: "https://accord.test")!,
        session: StubURLProtocol.makeSession()
    )

    override func tearDown() {
        StubURLProtocol.handler = nil
        super.tearDown()
    }

    // MARK: Requests

    func testGetBuildsTheURLFromPathAndQuery() async throws {
        let url = try await requestedURL(query: [
            URLQueryItem(name: "q", value: "âmbar & rosa"),
            URLQueryItem(name: "note", value: "rose"),
            URLQueryItem(name: "note", value: "musk")
        ])

        XCTAssertEqual(
            url,
            "https://accord.test/api/v1/perfumes?q=%C3%A2mbar%20%26%20rosa&note=rose&note=musk"
        )
    }

    func testGetEscapesPlusSigns() async throws {
        let url = try await requestedURL(query: [URLQueryItem(name: "q", value: "a+b")])

        XCTAssertEqual(url, "https://accord.test/api/v1/perfumes?q=a%2Bb")
    }

    func testGetWithoutQueryHasNoQuestionMark() async throws {
        let url = try await requestedURL(query: [])

        XCTAssertEqual(url, "https://accord.test/api/v1/perfumes")
    }

    // MARK: Responses

    func testGetDecodesTheResponse() async throws {
        StubURLProtocol.handler = { _ in (200, #"{"slug": "dior", "name": "Dior"}"#) }

        let brand: BrandResponse = try await sut.get("brand")

        XCTAssertEqual(brand, BrandResponse(slug: "dior", name: "Dior"))
    }

    func testUnexpectedJSONIsAnInvalidResponse() async {
        StubURLProtocol.handler = { _ in (200, "<html></html>") }

        await assertGetThrows(.invalidResponse)
    }

    func testErrorStatusesBecomeAPIErrors() async {
        let expectations: [(status: Int, error: APIError)] = [
            (400, .rejected(status: 400)),
            (404, .notFound),
            (500, .serverFailure(status: 500)),
            (503, .serverFailure(status: 503))
        ]

        for expectation in expectations {
            StubURLProtocol.handler = { _ in (expectation.status, "{}") }
            await assertGetThrows(expectation.error)
        }
    }

    // MARK: Connection problems

    func testConnectionProblemsBecomeAPIErrors() async {
        let expectations: [(code: URLError.Code, error: APIError)] = [
            (.notConnectedToInternet, .offline),
            (.timedOut, .timedOut),
            (.cannotConnectToHost, .unreachable)
        ]

        for expectation in expectations {
            StubURLProtocol.handler = { _ in throw URLError(expectation.code) }
            await assertGetThrows(expectation.error)
        }
    }

    func testCancelledRequestIsNotAnAPIError() async {
        StubURLProtocol.handler = { _ in throw URLError(.cancelled) }

        do {
            let _: BrandResponse = try await sut.get("brand")
            XCTFail("Expected the request to be cancelled")
        } catch {
            XCTAssertTrue(error is CancellationError, "Got \(error)")
        }
    }

    // MARK: Helpers

    /// Makes a request and returns the address that reached the server.
    private func requestedURL(query: [URLQueryItem]) async throws -> String? {
        var url: URL?
        StubURLProtocol.handler = { request in
            url = request.url
            return (200, "[]")
        }
        let _: [BrandResponse] = try await sut.get("api/v1/perfumes", query: query)
        return url?.absoluteString
    }

    private func assertGetThrows(_ expected: APIError, file: StaticString = #filePath, line: UInt = #line) async {
        do {
            let _: BrandResponse = try await sut.get("brand")
            XCTFail("Expected \(expected)", file: file, line: line)
        } catch {
            XCTAssertEqual(error as? APIError, expected, file: file, line: line)
        }
    }
}
