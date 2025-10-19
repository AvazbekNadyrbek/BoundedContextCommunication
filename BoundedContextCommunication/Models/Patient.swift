//
//  Patient.swift
//  BoundedContextCommunication
//
//  Created by Авазбек Надырбек уулу on 19.10.25.
//

import Foundation

struct Patient: Identifiable {
    let id: UUID?
    let name: String
    let dateOfBirth: Date
}
