//
//  SearchModel.swift
//  Tvmaze
//
//  Created by Zaur Asgarov on 05.06.26.
//

import Foundation

struct SearchModel: Codable, Hashable{
    let score: Double?
    let show: ShowModel
}

