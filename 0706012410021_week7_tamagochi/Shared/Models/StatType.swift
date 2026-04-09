//
//  Untitled.swift
//  0706012410021_week7_tamagochi
//
//  Created by student on 09/04/26.
//

import Foundation

enum StatType: CaseIterable {
    case hunger, cleanliness, fun, energy
    
    var label: String {
        switch self {
        case .hunger        : return "Hunger"
        case .cleanliness   : return "Cleanliness"
        case .fun           : return "Fun"
        case .energy        : return "Energy"
        }
    }
    
    var icon: String {
        switch self {
        case .hunger        : return "fork.knife"
        case .cleanliness   : return "sparkles"
        case .fun           : return "figure.run"
        case .energy        : return "bolt.fill"
        }
    }
    
    var color: String {
        switch self {
        case .hunger        : return "orange"
        case .cleanliness   : return "blue"
        case .fun           : return "pink"
        case .energy        : return "purple"
        }
    }
}
