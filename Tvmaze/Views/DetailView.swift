//
//  DetailView.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 07.05.26.
//

import SwiftUI

struct DetailView: View {
    let show: ShowModel
    
    var body: some View {
        ScrollView{
            VStack(alignment: .leading , spacing: 3){
                AsyncImage(url: URL(string: show.image!.original!)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .scaledToFill()
                }placeholder: {
                    ProgressView()
                }
                //.frame(height: 400)
                .frame(maxWidth: .infinity)
                .clipped()
                
                VStack(alignment: .leading , spacing: 12){
                    Text(show.name ?? "Unknown")
                        .font(.largeTitle)
                        .bold()
                    Text((show.genres ?? [""]).joined(separator: "•"))
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    HStack{
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text(("\(show.rating.average ?? 0.0)").prefix(3))
                            .font(.headline)
                            .bold()
                    }
                    
                    Divider()
                        .frame(maxWidth: .infinity)
                        .background(.white)
                        .padding(.horizontal)
                    
                    Text("Status: \(show.status)")
                    Text("Language: \(show.language)")
                    Text("Runtime: \(show.runtime!) mins")
                    Text("Premiered: \(show.premiered)")
                    Text("Ended: \(show.ended ?? "Not available")")
                    
                    Divider()
                        .frame(maxWidth: .infinity)
                        .background(.white)
                        .padding(.horizontal)
                    
                    Text("Summary")
                        .font(.headline)
                    Text(show.summary ?? "Unkmown")
                        .font(.body)
                }
                .padding()
            }
        }
        .ignoresSafeArea(.all)
    }
}
