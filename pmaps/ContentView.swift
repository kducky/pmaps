//
//  ContentView.swift
//  pmaps
//
//  Created by Karina See on 2/28/26.
//

import SwiftUI

struct ContentView: View {
    enum AppState { case start, onboarding, home }
    @State private var appState: AppState = .start

    var body: some View {
        switch appState {
        case .start:
            StartScreen(onStart: { appState = .onboarding }, onHome: { appState = .home })
        case .onboarding:
            OnboardingFlow(onComplete: { appState = .home })
        case .home:
            HomeScreen()
        }
    }
}

#Preview {
    ContentView()
}
