//
//  AppointmentManagementStore.swift
//  BoundedContextCommunication
//
//  Created by Авазбек Надырбек уулу on 19.10.25.
//

import Foundation
import Observation

@Observable
class AppointmentManagementStore{
    
    let httpClient: HTTPClient
    
    init(httpClient: HTTPClient) {
        self.httpClient = httpClient
    }
    
    func scheduleAppoitment(_ patient: Patient) async throws -> Appointment{
        
        // getAllergies
        let allergies: [Allergy] = try await self.httpClient.request(.allergies(patient.id!))

        return Appointment(patient: patient, allergies: allergies)
    }
    
}
