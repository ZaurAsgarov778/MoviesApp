//
//  SettingsView.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 11.06.26.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("isDarkMode") var isDarkMode: Bool = true
    
    var body: some View {
        VStack{
            Form{
                Section("Mode Picker"){
                    Picker("Theme" , selection: $isDarkMode){
                        Label("Dark" , systemImage: "moon.fill")
                            .tag(true)
                        Label("Light" , systemImage: "sun.max.fill")
                            .tag(false)
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Mode Toggle"){
                    Toggle(isOn: $isDarkMode){
                        Label(
                            isDarkMode ? "Dark" : "Light" ,
                            systemImage: isDarkMode ? "moon.fill" : "sun.max.fill"
                        )
                    }
                    .tint(.red)
                }
            }
        }
        .navigationTitle("Settings")
    }
}
