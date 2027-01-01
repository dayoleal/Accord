//
//  APIError.swift
//  Accord
//
//  Created by Dayô Araújo on 01/01/27.
//

import Foundation

/// The ways a request to the Accord API can fail, each with a message ready to show to the user.
enum APIError: LocalizedError, Equatable {

    /// The device has no internet connection.
    case offline

    /// The server took too long to answer.
    case timedOut

    /// The server could not be reached, for example because it is turned off.
    case unreachable

    /// The server does not have what was requested (404).
    case notFound

    /// The server refused the request (any other 4xx).
    case rejected(status: Int)

    /// The server failed (5xx).
    case serverFailure(status: Int)

    /// The server answered with something the app does not understand.
    case invalidResponse

    /// Translates the errors of `URLSession`.
    init(_ error: URLError) {
        switch error.code {
        case .notConnectedToInternet, .networkConnectionLost, .dataNotAllowed:
            self = .offline
        case .timedOut:
            self = .timedOut
        default:
            self = .unreachable
        }
    }

    var errorDescription: String? {
        switch self {
        case .offline:
            return "Você está sem internet. Verifique a conexão e tente de novo."
        case .timedOut:
            return "O servidor demorou para responder. Tente de novo."
        case .unreachable, .serverFailure:
            return "O servidor está indisponível. Tente de novo mais tarde."
        case .notFound:
            return "Não encontramos o que você procura."
        case .rejected, .invalidResponse:
            return "Não foi possível carregar os dados."
        }
    }
}
