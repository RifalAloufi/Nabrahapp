//
//  nabrahappApp.swift
//  nabrahapp
//
//  Created by Rifal  on 13/07/1448 AH.
//
import SwiftData
import SwiftUI

@main
struct nabrahappApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Phrase.self)
    }
}
