//
//  GetSearchAPI.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 06.06.26.
//

import Foundation

class SearchService{
    func search(query: String, completion: @escaping(Result<[SearchModel], Error>) -> Void){
        guard let sUrl = URL(string: "https://api.tvmaze.com/search/shows?q=\(query)") else{
            return
        }
        
        URLSession.shared.dataTask(with: sUrl){ data , response , error in
            if let error = error{
                DispatchQueue.main.async{
                    completion(.failure(error))
                }
                return
            }
            
            guard let data = data else{return}
            
            if let jsonString = String(data: data, encoding: .utf8) {
                print("JSON RESPONSE:")
                print(jsonString)
            }else {
                print("Could not convert response data to String")
            }
            
            do{
                let searchedFilms = try JSONDecoder().decode([SearchModel].self, from: data)
                DispatchQueue.main.async{
                    completion(.success(searchedFilms))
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
