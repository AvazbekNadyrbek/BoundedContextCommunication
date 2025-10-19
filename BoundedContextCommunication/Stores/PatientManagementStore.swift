//
//  PatientManagementStore.swift
//  BoundedContextCommunication
//
//  Created by Авазбек Надырбек уулу on 19.10.25.
//

import Foundation
import Observation

@Observable
class PatientManagementStore {
    
    let httpClient: HTTPClient
    var patients: [Patient] = []
    
    init(httpClient: HTTPClient) {
        self.httpClient = httpClient
    }
    
    func loadPatients() async throws {
        self.patients = try await self.httpClient.request(.patient)
    }
    
    func patientById(_ id: UUID) -> Patient? {
        self.patients.first(where: { $0.id == id })
    }
    

    
    func allergyByPatientId(_ patientId: UUID) async throws -> [Allergy] {
        let allergies: [Allergy] = try await self.httpClient.request(.allergies(patientId))
        return allergies
    }
}
