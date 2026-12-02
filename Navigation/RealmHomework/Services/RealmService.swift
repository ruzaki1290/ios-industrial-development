//
//  RealmServices.swift
//  Navigation
//

import Foundation
import RealmSwift

final class RealmService {
    
    private let realm: Realm
    
    init() throws {
        realm = try Realm()
    }
    
    func saveQuote(_ dto: QuoteDTO) throws {
        
        guard realm.object(
            ofType: QuoteObject.self,
            forPrimaryKey: dto.id
        ) == nil else {
            return
        }
        
        let quote = QuoteObject()
        quote.id = dto.id
        quote.value = dto.value
        quote.downloadedAt = Date()
        
        for categoryName in Set(dto.categories) {
            if let existingCategory = realm.object(
                ofType: CategoryObject.self,
                forPrimaryKey: categoryName
            ) {
                quote.categories.append(existingCategory)
            } else {
                let category = CategoryObject()
                category.name = categoryName
                quote.categories.append(category)
            }
        }
        
        try realm.write {
            realm.add(quote)
        }
        
    } // saveQuote()
    
} // RealmService
