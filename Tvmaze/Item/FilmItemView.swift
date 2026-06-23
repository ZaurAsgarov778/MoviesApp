//
//  FilmItemView.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 07.05.26.
//

import SwiftUI

struct FilmItemView: View {
    let film: ShowModel
    
    var body: some View {
        VStack{
            if let imageurl = film.image?.original{
                let url = URL(string: imageurl)
                AsyncImage(url: url){ img in
                    img
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 300)
                .frame(maxWidth: .infinity)
            }
        }
    }
}

