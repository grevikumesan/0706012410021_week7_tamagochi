//
//  AboutView.swift
//  0706012410021_week7_tamagochi
//
//  Created by student on 09/04/26.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: "info.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            
            Text("Pet Simulator")
                .font(.title)
                .fontWeight(.bold)
            
            VStack(alignment: .leading, spacing: 6) {
                infoRow(label: "Name", value: "Alvaro Grevi Kumesan")
                infoRow(label: "NIM", value: "0706012410021")
                infoRow(label: "Class", value: "MAD - Lab Week 7")
            }
            
            Text("This app demonstrates cross-platform state management between iPadOS and watchOS.")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Spacer()
        }
        .padding()
        .navigationTitle("About")
    }
    
    private func infoRow(label: String, value: String) -> some View {
        HStack {
            Text("\(label):")
                .fontWeight(.semibold)
            Text(value)
        }
        .font(.subheadline)
    }
}

#Preview {
    NavigationStack {
        AboutView()
            .environmentObject(PetViewModel())
    }
}
