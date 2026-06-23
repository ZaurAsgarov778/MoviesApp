//
//  GetEpisodesAPI.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 19.05.26.
//

import Foundation

class GetEpisodesService{
    func fetchEpisodes(seasonId: Int , completion: @escaping(Result<[EpisodeModel], Error>) -> Void){
        guard let eUrl = URL(string: "https://api.tvmaze.com/seasons/\(seasonId)/episodes") else{
            return
        }
        
        URLSession.shared.dataTask(with: eUrl) { data , response , error in
            if let error = error{
                DispatchQueue.main.async{
                    completion(.failure(error))
                }
                return
            }
            
            guard let data = data else{return}
            
            do{
                let episodes = try JSONDecoder().decode([EpisodeModel].self , from: data)
                DispatchQueue.main.async{
                    completion(.success(episodes))
                }
            }catch{
                DispatchQueue.main.async{
                    completion(.failure(error))
                }
            }
        }
        .resume()
    }
}
