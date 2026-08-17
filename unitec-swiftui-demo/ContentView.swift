//
//  ContentView.swift
//  unitec-swiftui-demo
//
//  Created by Carlos Lopez on 13/08/26.
//

import SwiftUI

struct ContentView: View {
    // MARK: - TODO 1: State Management (Live Demo)
    // Add the "Single Source of Truth" here
    @State private var isPlaying: Bool = false
    @State private var selectedSpeed: Double = 1.0
    
    var body: some View {
        VStack(spacing: 25) {
            // Header
            Text("Mini Reproductor SwiftUI")
                .font(.largeTitle)
                .bold()
                .foregroundColor(.blue)
            
            Spacer().frame(height: 10)
            
            // MARK: - TODO 2: Action Button and Event Integration
            // Replace the static action and hardcoded icon with @State mutation
            Button(action: {
                isPlaying.toggle()
            }) {
                Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.blue)
            }
            
            // MARK: - TODO 3: Selection Control (Picker)
            // Bind the selection using a Binding ($selectedSpeed)
            VStack(alignment: .leading, spacing: 8) {
                Text("Velocidad de Reproducción")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                // TODO: Connect selection to $selectedSpeed
                Picker("Velocidad", selection: $selectedSpeed) {
                    Text("0.5x").tag(0.5)
                    Text("1.0x").tag(1.0)
                    Text("2.0x").tag(2.0)
                }
                .pickerStyle(.segmented)
            }
            .padding(.horizontal)
            
            // Current state (Support display)
            HStack {
                Text("Estado:")
                    .bold()
                    .foregroundColor(.primary)
                
                Text("\(isPlaying ? "Reproduciendo" : "Pausado") (\(getSpeed()))") // TODO: Reflect dynamic @State values
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding(.top)
        }
        .padding()
        .tint(.blue)
    }
    
    func getSpeed() -> String {
        if selectedSpeed == 1.0 {
            return "1.0x"
        } else if selectedSpeed == 0.5 {
            return "0.5x"
        } else {
            return "2.0x"
        }
    }
}


#Preview {
    ContentView()
}
