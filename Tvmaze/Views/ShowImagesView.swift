//
//  ShowImagesView.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 26.05.26.
//

import SwiftUI

struct ShowImagesView: View {
    let id: Int
    @StateObject private var viewModel = ShowImagesViewModel()
    let columns = [
        GridItem(.flexible()) ,
        GridItem(.flexible())
    ]
    
    var body: some View {
        ZStack{
            Color.black.edgesIgnoringSafeArea(.all)
            
            if viewModel.isLoading{
                Text("Yuklenir...")
            }else if let error = viewModel.errorMessage{
                Text("xeta var: \(error)")
            }else{
                ScrollView{
                    LazyVGrid(columns: columns , spacing: 8){
                        ForEach(viewModel.images){ image in
                            if image.resolutions != nil && image.resolutions?.original != nil && image.resolutions?.original?.url != nil{
                                AsyncImage(url: URL(string: image.resolutions!.original!.url!)){ img in
                                    img
                                        .resizable()
                                        .scaledToFill()
                                } placeholder: {
                                    ProgressView()
                                }
                            }
                        }
                    }
                }
            }
        }
        .onAppear{
            viewModel.loadImages(id: id)
        }
    }
}
