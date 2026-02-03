//
//  ContentView.swift
//  SheetsPort
//
//  Created by Balaji Venkatesh on 16/10/25.
//

import SwiftUI
import MapKit
struct ContentView: View {
    @State private var showSheet: Bool = true
    var body: some View {
        if #available(iOS 26.0, *) {
            Map()
                .iOS26Sheet(minimumCornerRadius: 60, padding: 25, isPresented: $showSheet) {
                    VStack{
                       
                        
                    }
                    
                        .presentationDetents([.height(80), .height(400), .fraction(0.99)])
                    .presentationBackgroundInteraction(.enabled(upThrough: .height(400)))
                } background: {
                    Rectangle()
                        .fill(.background)
                }
        }
        else{
            if #available(iOS 17.0, *) {
                Map()
                    .iOS26Sheet(minimumCornerRadius: 60, padding: 25, isPresented: $showSheet) {
                        VStack{
                            
                            
                        }
                        
                        .presentationDetents([.height(60), .height(400), .fraction(0.99)])
                        .presentationBackgroundInteraction(.enabled(upThrough: .height(400)))
                    } background: {
                        Rectangle()
                            .fill(.background)
                    }
            }
        }

        }
    }


#Preview {
    ContentView()
}
