//
//  ContentView.swift
//  BoundedContextCommunication
//
//  Created by Авазбек Надырбек уулу on 19.10.25.
//

import SwiftUI
import Observation

func sortPatients() {
    
}
struct ContentView: View {
    
    @Environment(PatientManagementStore.self) private var patientManagementStore
    @Environment(AppointmentManagementStore.self) private var appointmentManagementStore
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
            
            // PatientListView(patient: patientManagementStore.patient)
            // AppoitnmentListView(appointment: appontmentManagementStore)
        }
        .padding()
    }
}

#Preview {
    ContentView()
        .environment(AppointmentManagementStore(httpClient: HTTPClient()))
        .environment(PatientManagementStore(httpClient: HTTPClient()))
}
