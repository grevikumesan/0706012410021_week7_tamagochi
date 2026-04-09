//
//  WatchStatusView.swift
//  0706012410021_week7_tamagochi
//
//  Created by student on 09/04/26.
//

import SwiftUI

struct WatchStatusView: View {
    @EnvironmentObject var vm: PetViewModel
    
    var body: some View {
        TabView {
            statusPage
            
            actionPage(stat: vm.pet.energy, label: "Energy", icon: "moon.fill", color: .purple, action: vm.rest, buttonLabel: "Rest")
            actionPage(stat: vm.pet.cleanliness, label: "Cleanliness", icon: "sparkles", color: .blue, action: vm.clean, buttonLabel: "Clean")
            actionPage(stat: vm.pet.fun, label: "Fun", icon: "figure.run", color: .pink, action: vm.play, buttonLabel: "Play")
            actionPage(stat: vm.pet.hunger, label: "Hunger", icon: "fork.knife", color: .orange, action: vm.feed, buttonLabel: "Feed")
        }
        .tabViewStyle(.page)
    }
    
    private var statusPage: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Status")
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .center)
            
            statRow(label: "Hunger", stat: vm.pet.hunger)
            statRow(label: "Clean", stat: vm.pet.cleanliness)
            statRow(label: "Energy", stat: vm.pet.energy)
            statRow(label: "Fun", stat: vm.pet.fun)
        }
        .padding()
    }
    
    private func statRow(label: String, stat: Stat) -> some View {
        HStack {
            Text(label)
                .font(.caption)
            Spacer()
            Text("\(Int(stat.percentage * 100))%")
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.green)
        }
    }
    
    private func actionPage(stat: Stat, label: String, icon: String, color: Color, action: @escaping () -> Void, buttonLabel: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            
            Text(label)
                .font(.headline)
            
            ProgressView(value: stat.percentage)
                .tint(color)
            
            Text("\(Int(stat.percentage * 100))%")
                .font(.caption)
                .foregroundColor(.secondary)
            
            Button(action: action) {
                Text(buttonLabel)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .background(color)
                    .cornerRadius(8)
            }
            .buttonStyle(.plain)
        }
        .padding()
    }
}

#Preview {
    WatchStatusView()
        .environmentObject(PetViewModel())
}
