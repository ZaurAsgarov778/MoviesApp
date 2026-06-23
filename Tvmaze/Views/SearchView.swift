//
//  SearchView.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 05.06.26.
//

import SwiftUI

struct SearchView: View {
    @ObservedObject var viewModel = SearchViewModel()
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    @State private var searchText = ""
    
    var body: some View {
        VStack(spacing: 10){
            // MARK: - Search Bar Section
            HStack{
                TextField("Search...", text: $searchText)
                    .padding()
                    .background(Color.gray.opacity(0.3))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                Button(action: {
                    viewModel.makeSearch(query: searchText)
                }){
                    Text("Search")
                        .padding()
                        .background(Color.red)
                        .foregroundStyle(Color.white)
                        .cornerRadius(12)
                }
            }
            .padding(.horizontal)
            
            // MARK: - Films Section
            if searchText == "" {
                Text("You dont searched any films")
                    .font(.headline)
                    .bold()
            }else{
                ScrollView{
                    if viewModel .isLoading {
                        Text("Yuklenir...")
                    }else if let error = viewModel.errorMessage{
                       Text("Xeta var: \(error)")
                    }else{
                        LazyVGrid(columns: columns){
                            ForEach(viewModel.searchedFilms , id: \.self){ search in
                                NavigationLink(destination: DetailView2(id: search.show.id)){
                                    FilmItemView(film: search.show)
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

