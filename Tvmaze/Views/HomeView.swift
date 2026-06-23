//
//  HomeView.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 07.05.26.
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: ShowsViewModel
    let columns = [
        GridItem(.flexible(), spacing: 8) ,
        GridItem(.flexible(), spacing: 8)
    ]
    
    var body: some View {
        VStack{
            ScrollView{
                if viewModel.isLoading{
                    Text("Yuklenir...")
                }else if let error = viewModel.errorMessage{
                    Text("Xeta var: \(error)")
                }else{
                    LazyVGrid(columns: columns , spacing: 1){
                        ForEach(viewModel.shows){ show in
                            NavigationLink(destination: DetailView2(id: show.id)){
                                FilmItemView(film: show)
                            }
                        }
                    }
                    .padding(.horizontal , 8)
                }
            }
            .task{
                if viewModel.shows.isEmpty{
                   await viewModel.loadShows()
                }
            }
        }
    }
}
