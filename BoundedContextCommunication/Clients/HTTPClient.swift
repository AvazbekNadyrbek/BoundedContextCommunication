//
//  HTTPClient.swift
//  BoundedContextCommunication
//
//  Created by Авазбек Надырбек уулу on 19.10.25.
//

import Foundation

enum EndPoint {
    case patient
    case allergies(UUID)
}

struct HTTPClient {
    func request<T>(_ endPoint: EndPoint) async throws -> [T] {
        return []
    }
}
