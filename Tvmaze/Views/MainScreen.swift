//
//  MainScreen.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 05.06.26.
//

import SwiftUI

struct MainScreen: View {
    @StateObject private var homeVM = ShowsViewModel()

    var body: some View{
        NavigationStack{
            TabView{
                HomeView(viewModel: homeVM)
                    .tabItem{
                        Image(systemName: "house")
                        Text("Home")
                    }
                SearchView()
                    .tabItem {
                        Image(systemName: "magnifyingglass")
                        Text("Search")
                    }
                SettingsView()
                    .tabItem{
                        Image(systemName: "gear")
                        Text("Settings")
                    }
                    .navigationTitle("Settings")
            }
        }
    }
}
