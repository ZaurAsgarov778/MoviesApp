//
//  DetailView2.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 13.05.26.
//

import SwiftUI

struct DetailView2: View {
    let id: Int
    @StateObject private var viewModel = ShowByIdViewModel()
    @StateObject private var seasonsVM = SeasonsViewModel()
    
    var body: some View {
        VStack{
            if viewModel.isLoading{
                Text("Yuklenir...")
                    .foregroundStyle(.white)
            }else if let error = viewModel.errorMessage{
                Text("Xeta var...\(error)")
            }else{
                if viewModel.show != nil{
                    ScrollView{
                        VStack(alignment: .leading , spacing: 3){
                            // MARK: - Show Details
                            if let imageUrl = viewModel.show?.image?.original{
                                let url = URL(string: imageUrl)
                                AsyncImage(url: url){ image in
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
                            }
                            
                            VStack(alignment: .leading , spacing: 12){
                                Text(viewModel.show!.name ?? "unknown")
                                    .font(.largeTitle)
                                    .bold()
                                Text((viewModel.show!.genres ?? [""]).joined(separator: "•"))
                                    .font(.headline)
                                    .foregroundStyle(.secondary)
                                HStack{
                                    Image(systemName: "star.fill")
                                        .foregroundColor(.yellow)
                                    Text(("\(viewModel.show!.rating.average ?? 0.0)").prefix(3))
                                        .font(.headline)
                                        .bold()
                                    Spacer()
                                    
                                    NavigationLink(destination: ShowImagesView(id: id)){
                                        Text("Go to Images")
                                    }
                                }
                                
                                Divider()
                                    .frame(maxWidth: .infinity)
                                    .background(.white)
                                    .padding(.horizontal)
                                
                                Text("Status: \(viewModel.show?.status ?? "Not available")")
                                Text("Language: \(viewModel.show?.language ?? "Not available")")
                                Text("Runtime: \(viewModel.show?.runtime ?? 0) mins")
                                Text("Premiered: \(viewModel.show?.premiered ?? "Not available")")
                                Text("Ended: \(viewModel.show?.ended ?? "Not available")")
                                
                                Divider()
                                    .frame(maxWidth: .infinity)
                                    .background(.white)
                                    .padding(.horizontal)
                                
                                Text("Summary")
                                    .font(.headline)
                                Text(htmlToString(viewModel.show?.summary ?? ""))
                                
                                Divider()
                                    .frame(maxWidth: .infinity)
                                    .background(.white)
                                    .padding(.horizontal)
                                
                                Text("Seasons")
                                    .font(.title)
                                    .fontWeight(.semibold)
                                
                                // MARK: - Seasons Details
                                if seasonsVM.isLoading{
                                    Text("Sezonlar yuklenir...")
                                }else if let error = seasonsVM.errorMessage{
                                    Text("Seasons error: \(error)")
                                }else{
                                    VStack{
                                        ForEach(seasonsVM.seasons){ season in
                                            HStack(spacing: 20){
                                                if let imageurl = season.image?.original{
                                                    let url = URL(string: imageurl)
                                                    AsyncImage(url: url) { image in
                                                        image
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fill)
                                                            .scaledToFill()
                                                    }placeholder: {
                                                        ProgressView()
                                                    }
                                                    //.frame(height: 200)
                                                    .frame(width: 100)
                                                    .clipped()
                                                }
                                                
                                                VStack(alignment: .leading , spacing: 3){
                                                    Text("Season \(season.number ?? 0)")
                                                    Text("\(season.episodeOrder ?? 0) Episodes")
                                                    Text("Release date \(season.premiereDate ?? "No Premiere Date")")
                                                    NavigationLink(destination: EpisodesView(seasonId: season.id)){
                                                        Text("Go Episodes")
                                                            .foregroundStyle(.blue)
                                                    }
                                                }
                                            }
                                            .padding()
                                        }
                                                                        }
                                }
                            }
                            .padding()
                        }
                    }
                    .ignoresSafeArea(.all)
                }
            }
        }
        .task {
            seasonsVM.loadSeasons(id: id)
            viewModel.loadsShow(id: id)
        }
    }
    
    func htmlToString(_ html: String) -> String {
        guard let data = html.data(using: .utf8) else { return "" }

        let attributed = try? NSAttributedString(
            data: data,
            options: [
                .documentType: NSAttributedString.DocumentType.html,
                .characterEncoding: String.Encoding.utf8.rawValue
            ],
            documentAttributes: nil
        )

        return attributed?.string ?? ""
        
    }
}
