//
//  QuoteDTO.swift
//  Navigation
//

import Foundation

struct QuoteDTO: Decodable {
    
    let id: String
    let value: String
    let categories: [String]
    
}

