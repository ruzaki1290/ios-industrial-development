//
//  QuoteObject.swift
//  Navigation
//

import Foundation
import RealmSwift

class QuoteObject: Object {
    
    @Persisted(primaryKey: true) var id: String
    @Persisted var value: String
    @Persisted var downloadedAt: Date = Date()
    @Persisted var categories: List<CategoryObject>
    
}
