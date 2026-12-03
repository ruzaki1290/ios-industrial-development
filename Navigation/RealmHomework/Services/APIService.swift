//
//  APIService.swift
//  Navigation
//

import Foundation

final class APIService {
    
    private let baseURL = "https://api.chucknorris.io/jokes/random"
    
    func fetchRandomQuote() async throws -> QuoteDTO {
        
        guard let url = URL(string: baseURL) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(QuoteDTO.self, from: data)
        
    } // fetchRandomQuote()
    
} // APIService
