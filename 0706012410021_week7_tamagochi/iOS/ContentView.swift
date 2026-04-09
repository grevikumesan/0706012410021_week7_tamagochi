//
//  ContentView.swift
//  0706012410021_week7_tamagochi
//
//  Created by student on 09/04/26.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var vm = PetViewModel()
    @State private var selectedItem: SidebarItem? = .dashboard
    var body: some View {
        NavigationSplitView {
            sidebarView
        } detail: {
            detailView
        }
        .environmentObject(vm)
    }
    
    private var sidebarView: some View {
        List(SidebarItem.allCases, selection: $selectedItem) { item in Label(item.label, systemImage: item.icon)
                .tag(item)
        }
        .navigationTitle("Tamagochi")
    }
    
    @ViewBuilder
    private var detailView: some View {
        switch selectedItem {
        case .dashboard, .none:
            HomeView()
        case .shop:
            ShopView()
        case .about:
            AboutView()
        }
    }
}

enum SidebarItem: String, CaseIterable, Identifiable {
    case dashboard, shop, about
    
    var id: String { rawValue }
    
    var label: String {
        switch self {
        case .dashboard : return "Status"
        case .shop      : return "Shop"
        case .about     : return "About"
        }
    }
    
    var icon: String {
        switch self {
        case .dashboard : return "heart.fill"
        case .shop      : return "cart.fill"
        case .about     : return "info.circle"
        }
    }
}

#Preview {
    ContentView()
}
