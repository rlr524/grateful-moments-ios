//
//  DataContainer.swift
//  GratefulMoments
//
//  Created by Rob Ranf on 11/14/25.
//

import SwiftData
import Foundation
import SwiftUI

@Observable
@MainActor
class DataContainer {
    let mc: ModelContainer
    
    var ctx: ModelContext {
        mc.mainContext
    }
    
    init(includeSampleMoments: Bool = false) {
        let schema = Schema([
            Moment.self
        ])
        
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: includeSampleMoments
        )
        
        do {
            mc = try ModelContainer(for: schema, configurations: [modelConfiguration])
            
            if includeSampleMoments {
                loadSampleMoments()
            }
            try ctx.save()
        } catch {
            fatalError("Could not create ModelContainer: \(error.localizedDescription)")
        }
    }
    
    private func loadSampleMoments() {
        for moment in Moment.sampleData {
            ctx.insert(moment)
        }
    }
}

/*
 With the .sampleDataContainer() convenience modifier, you don’t need to manually create a data
 container in every preview: You can add .sampleDataContainer() to provide your sample data.
 Marking the DataContainer class with @MainActor ensures that any interactions with the container
 from your views happen on the main thread, which is required for UI updates.
 */

private let sampleContainer = DataContainer(includeSampleMoments: true)

extension View {
    func sampleDataContainer() -> some View {
        self
            .environment(sampleContainer)
            .modelContainer(sampleContainer.mc)
    }
}
