//
//  HomeView.swift
//  0706012410021_week7_tamagochi
//
//  Created by student on 09/04/26.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var vm: PetViewModel
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                petImageSection
                petNameSection
                statGridSection
                walletSection
                changeIndicatorSection
            }
            .padding()
        }
        .navigationTitle("Dashboard")
    }

    private var petImageSection: some View {
        Image(vm.pet.imageName)
            .resizable()
            .scaledToFill()
            .frame(maxWidth: .infinity)
            .frame(height: 250)
            .clipped()
            .cornerRadius(16)
            .saturation(vm.pet.isDead ? 0 : 1)
            .overlay(alignment: .bottom) {
                if vm.pet.isDead {
                    deadOverlay
                }
            }
    }
    
    private var deadOverlay: some View {
        VStack(spacing: 8) {
            Text("\(vm.pet.name) has died.")
                .font(.headline)
                .foregroundColor(.white)
            
            Button("Revive (Costs all money)") {
                vm.revive()
            }
            .font(.subheadline)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Color.red)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .padding()
        .background(.black.opacity(0.5))
        .cornerRadius(16)
        .padding()
    }
    
    private var petNameSection: some View {
        Text(vm.pet.name)
            .font(.title)
            .fontWeight(.bold)
    }
    
    private var statGridSection: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
            StatBarView(
                label: "Hunger",
                stat: vm.pet.hunger,
                color: .orange,
                buttonLabel: "Feed",
                action: { vm.feed() }
            )
            StatBarView(
                label: "Cleanliness",
                stat: vm.pet.cleanliness,
                color: .blue,
                buttonLabel: "Clean",
                action: { vm.clean() }
            )
            StatBarView(
                label: "Fun",
                stat: vm.pet.fun,
                color: .pink,
                buttonLabel: "Play",
                action: { vm.play() }
            )
            StatBarView(
                label: "Energy",
                stat: vm.pet.energy,
                color: .purple,
                buttonLabel: "Rest",
                action: { vm.rest() }
            )
        }
        .disabled(vm.pet.isDead)
    }
    
    private var walletSection: some View {
        Text("Wallet: $\(Int(vm.pet.money))")
            .font(.headline)
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            .background(Color(.systemGray6))
            .cornerRadius(12)
    }
    
    private var changeIndicatorSection: some View {
        Group {
            if !vm.lastChangeMessage.isEmpty {
                Text(vm.lastChangeMessage)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
            .environmentObject(PetViewModel())
    }
}
