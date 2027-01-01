//
//  APIClient.swift
//  Accord
//
//  Created by Dayô Araújo on 01/01/27.
//

import Foundation

/// Reads data from the Accord API.
///
/// Services depend on this protocol, so tests can replace the network with a double.
protocol APIClient {

    /// Requests a path and decodes its JSON.
    ///
    /// - Parameters:
    ///   - path: The path after the server address, such as `"api/v1/families"`.
    ///   - query: The query parameters. A name can appear more than once.
    /// - Returns: The decoded response.
    /// - Throws: ``APIError``, or `CancellationError` if the task was cancelled.
    func get<Response: Decodable>(_ path: String, query: [URLQueryItem]) async throws -> Response
}

extension APIClient {

    /// Requests a path without query parameters.
    func get<Response: Decodable>(_ path: String) async throws -> Response {
        try await get(path, query: [])
    }
}

/// The ``APIClient`` used in production, backed by `URLSession`.
struct URLSessionAPIClient: APIClient {

    /// The address of the server, such as `http://localhost:8080`.
    let baseURL: URL

    /// The session that makes the requests. Tests inject one that never uses the network.
    var session: URLSession = .shared

    /// How long to wait for the server, in seconds.
    var timeout: TimeInterval = 30

    func get<Response: Decodable>(_ path: String, query: [URLQueryItem]) async throws -> Response {
        let data = try await load(makeRequest(path: path, query: query))
        do {
            return try JSONDecoder().decode(Response.self, from: data)
        } catch {
            throw APIError.invalidResponse
        }
    }

    private func makeRequest(path: String, query: [URLQueryItem]) -> URLRequest {
        var url = baseURL.appendingPathComponent(path)
        if !query.isEmpty, var components = URLComponents(url: url, resolvingAgainstBaseURL: true) {
            components.queryItems = query
            // URLComponents keeps "+" as it is, but servers read it as a space.
            components.percentEncodedQuery = components.percentEncodedQuery?
                .replacingOccurrences(of: "+", with: "%2B")
            url = components.url ?? url
        }

        var request = URLRequest(url: url, timeoutInterval: timeout)
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        return request
    }

    private func load(_ request: URLRequest) async throws -> Data {
        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: request)
        } catch let error as URLError where error.code == .cancelled {
            throw CancellationError()
        } catch let error as URLError {
            throw APIError(error)
        }

        guard let status = (response as? HTTPURLResponse)?.statusCode else {
            throw APIError.invalidResponse
        }
        switch status {
        case 200..<300:
            return data
        case 404:
            throw APIError.notFound
        case 400..<500:
            throw APIError.rejected(status: status)
        case 500..<600:
            throw APIError.serverFailure(status: status)
        default:
            throw APIError.invalidResponse
        }
    }
}
