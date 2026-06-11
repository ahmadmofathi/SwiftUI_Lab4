//
//  lec3LabApp.swift
//  lec3Lab
//
//  Created by Ahmad Fathy on 10/06/2026.
//
import SwiftUI
import SwiftData

@main
struct lec3LabApp: App {

    var body: some Scene {

        WindowGroup {
            ContentView()
        }
        .modelContainer(for: GroceryItem.self)
    }
}
