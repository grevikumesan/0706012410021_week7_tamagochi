//
//  StarBarView.swift
//  0706012410021_week7_tamagochi
//
//  Created by student on 09/04/26.
//

import SwiftUI

struct StatBarView: View {
    let label: String
    let stat: Stat
    let color: Color
    let buttonLabel: String
    let action: () -> Void
    
    var body: some View {
        VStack(spacing: 4) {
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
            
            ProgressView(value: stat.percentage)
                .tint(color)
            
            Text("\(Int(stat.value)) / \(Int(stat.maxValue))")
                .font(.caption2)
                .foregroundColor(.secondary)
            
            Button(action: action) {
                Text(buttonLabel)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(color)
                    .cornerRadius(10)
            }
        }
    }
}

#Preview {
    StatBarView(
        label: "Hunger",
        stat: Stat(value: 100, maxValue: 100),
        color: .orange,
        buttonLabel: "Feed",
        action: {}
    )
    .padding()
}
