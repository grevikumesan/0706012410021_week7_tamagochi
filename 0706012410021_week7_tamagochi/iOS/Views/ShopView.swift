//
//  ShopView.swift
//  0706012410021_week7_tamagochi
//
//  Created by student on 09/04/26.
//

import SwiftUI

struct ShopView: View {
    @EnvironmentObject var vm: PetViewModel
    private let upgradeCost: Double = 50
    
    var body: some View {
        List {
            Section("Current Balance") {
                HStack {
                    Text("$\(Int(vm.pet.money))")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Spacer()
                    Image(systemName: "dollarsign.circle.fill")
                        .foregroundColor(.green)
                        .font(.title)
                }
            }
            
            Section("Upgrades") {
                ForEach(StatType.allCases, id: \.label) { statType in
                    upgradeRow(for: statType)
                }
            }
        }
        .navigationTitle("Shop")
    }
    
    private func upgradeRow(for statType: StatType) -> some View {
        let currentMax = currentMax(for: statType)
        let canAfford = vm.canAfford(upgradeCost)
        
        return HStack {
            Image(systemName: statType.icon)
                .foregroundColor(color(for: statType))
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 2) {
                Text("Max \(statType.label) [Current Max: \(Int(currentMax))]")
                    .font(.subheadline)
                    .fontWeight(.medium)
                Text("Increases limit by 25")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Button("BUY $\(Int(upgradeCost))") {
                vm.upgradeStat(statType, cost: upgradeCost)
            }
            .font(.caption)
            .fontWeight(.semibold)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(canAfford ? Color.blue : Color.gray)
            .foregroundColor(.white)
            .cornerRadius(8)
            .disabled(!canAfford)
        }
    }
    
    private func currentMax(for statType: StatType) -> Double {
        switch statType {
        case .hunger: return vm.pet.hunger.maxValue
        case .cleanliness: return vm.pet.cleanliness.maxValue
        case .fun: return vm.pet.fun.maxValue
        case .energy: return vm.pet.energy.maxValue
        }
    }
    
    private func color(for statType: StatType) -> Color {
        switch statType {
        case .hunger        : return .orange
        case .cleanliness   : return .blue
        case .fun           : return .pink
        case .energy        : return .purple
        }
    }
}

#Preview {
    NavigationStack {
        ShopView()
            .environmentObject(PetViewModel())
    }
}
