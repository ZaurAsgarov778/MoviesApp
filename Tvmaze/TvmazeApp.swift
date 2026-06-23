//
//  TvmazeApp.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 06.05.26.
// mekteb 210

import SwiftUI

@main
struct TvmazeApp: App {
    @AppStorage("isDarkMode") private var isDarkMode: Bool = true
    
    var body: some Scene {
        WindowGroup {
            SplashScreen()
                .preferredColorScheme(isDarkMode ? .dark : .light)
        }
    }
}
/*
 if isdarkmode{
 .dark
 }else{
 .light
 }
 */
