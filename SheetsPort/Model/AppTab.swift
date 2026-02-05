//
//  AppTab.swift
//  SheetsPort
//
//  Created by Adarsh on 04/02/26.
//


import SwiftUI



/// Tab Enum
enum AppTab: String, CaseIterable {
    case explore = "Explore"
    case eats = "Eats"
    case play = "Play"
    case fitness = "Fitness"
    case transit = "Transit"
    
    enum CustomDetent {
        case small
        case medium
        case large
    }
    
    var symbolImage: String {
        switch self {
        case .explore:
            return "map.fill"
        case .eats:
            return "fork.knife"
        case .play:
            return "gamecontroller.fill"
        case .fitness:
            return "figure.cooldown"
        case .transit:
            return "tram.fill"
        }
    }
}






extension View {
    var isiOS26: Bool {
        if #available(iOS 26, *) {
            return true
        } else {
            return false
        }
    }
}
