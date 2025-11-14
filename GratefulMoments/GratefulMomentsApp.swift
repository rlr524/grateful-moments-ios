//
//  GratefulMomentsApp.swift
//  GratefulMoments
//
//  Created by Rob Ranf on 11/14/25.
//

import SwiftUI
import SwiftData

@main
struct GratefulMomentsApp: App {
    let dc = DataContainer(includeSampleMoments: true)
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(dc)
//            MomentEntryView()
//                .environment(dc)
        }
        .modelContainer(dc.mc)
    }
}
