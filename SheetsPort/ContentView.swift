//
//  ContentView.swift
//  SheetsPort
//
//  Created by Balaji Venkatesh on 16/10/25.
//

import SwiftUI
import MapKit
struct ContentView: View {
    @State private var activeTab: AppTab = .explore

    // iOS 16-compatible detents
    @State private var detent: PresentationDetent = .fraction(0.25)

    @State private var showSheet = true
//    @State private var showSheet = false
    
    var body: some View {
        //MARK: sheet start
        //MARK: iOS 26 and above
        if #available(iOS 26.0, *) {
            Map()
                .iOS26Sheet(minimumCornerRadius: 60, padding: 25, isPresented: $showSheet) {
                    VStack{
                        VStack{
                            Group {
                                               switch activeTab {
                                               case .explore:
                                                   Text("🏠 Home View")
                                               case .eats:
                                                   Text("🔍 Search View")
                                               case .play:
                                                   Text("👤 Profile View")
                                               case .fitness:
                                                   Text("📈 Analytics View")
                                                   
                                               case .transit:
                                                   Text("👤 Profile View")
                                               }
                                           }
                                           .frame(maxWidth: .infinity, maxHeight: .infinity)
                                           .padding(.horizontal,50)
                                           // MARK: - Custom Tab Bar
                                           CustomTabBar(
                                               activeTab: $activeTab,
                                               currentDetent: $detent
                                           )
                                           .padding(.bottom,15)
                            
                        }
                        
                    }
                    .ignoresSafeArea()
                    .interactiveDismissDisabled()

                        .presentationDetents([.height(80), .height(400), .fraction(0.99)])
                    .presentationBackgroundInteraction(.enabled(upThrough: .height(400)))
                } background: {
                    Rectangle()
                        .fill(.background)
                }
        }
        else{
            //MARK: iOS  17 to 26
            if #available(iOS 17.0, *) {
                Map()
                    .iOS26Sheet(minimumCornerRadius: 50, padding: 25, isPresented: $showSheet) {
                        VStack{
                            NavigationStack {
                                               switch activeTab {
                                               case .explore:
                                                   Text("🏠 Home View")
                                               case .eats:
                                                   Text("🔍 Search View")
                                               case .play:
                                                   Text("👤 Profile View")
                                               case .fitness:
                                                   Text("📈 Analytics View")
                                                   
                                               case .transit:
                                                   Text("👤 Profile View")
                                               }
                                           }
                            
                                           .frame(maxWidth: .infinity, maxHeight: .infinity)
                                          
                                           // MARK: - Custom Tab Bar
                                           CustomTabBar(
                                               activeTab: $activeTab,
                                               currentDetent: $detent
                                           )
                                           .padding(.bottom,20)
                        }
                        .interactiveDismissDisabled()
                        .presentationDetents([.height(60), .height(400), .fraction(0.99)])
                        .presentationBackgroundInteraction(.enabled(upThrough: .height(400)))
                        .presentationBackground(.background)
                        
                    }
                background: {
                        Rectangle()
                            .fill(.background)
                    }
            }
        }
//MARK: <----------sheet end-------->
        }
    }


#Preview {
    ContentView()
}
