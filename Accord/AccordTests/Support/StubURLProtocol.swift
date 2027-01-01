//
//  StubURLProtocol.swift
//  AccordTests
//
//  Created by Dayô Araújo on 01/01/27.
//

import Foundation

/// Answers the requests of a `URLSession` without using the network.
final class StubURLProtocol: URLProtocol {

    /// Decides the answer to each request. Throw a `URLError` to simulate a connection problem.
    static var handler: ((URLRequest) throws -> (status: Int, body: String))?

    /// A session whose requests all go to ``handler``.
    static func makeSession() -> URLSession {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [StubURLProtocol.self]
        return URLSession(configuration: configuration)
    }

    override class func canInit(with request: URLRequest) -> Bool { true }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }

    override func startLoading() {
        do {
            guard let handler = Self.handler, let url = request.url else { throw URLError(.badURL) }
            let answer = try handler(request)
            let response = HTTPURLResponse(url: url, statusCode: answer.status, httpVersion: nil, headerFields: nil)!
            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            client?.urlProtocol(self, didLoad: Data(answer.body.utf8))
            client?.urlProtocolDidFinishLoading(self)
        } catch {
            client?.urlProtocol(self, didFailWithError: error)
        }
    }

    override func stopLoading() {}
}
