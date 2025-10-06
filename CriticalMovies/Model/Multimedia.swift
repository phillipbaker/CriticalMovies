//
//  Multimedia.swift
//  CriticalMovies
//
//  Created by Phillip Baker on 1/24/22.
//

import Foundation

struct Multimedia: Decodable {
    let image: ArticleImage
    
    enum CodingKeys: String, CodingKey {
        case image = "default"
    }
}

struct ArticleImage: Decodable {
    let url: String
}
