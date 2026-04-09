//
//  TamagochiApp.swift
//  Tamagochi Watch App
//
//  Created by student on 09/04/26.
//

import SwiftUI

@main
struct TamagochiWatchApp: App {
    
    @StateObject private var vm = PetViewModel()
    
    var body: some Scene {
        WindowGroup {
            WatchStatusView()
                .environmentObject(vm)
        }
    }
}
