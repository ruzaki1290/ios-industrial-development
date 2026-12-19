//
//  CategoryObject.swift
//  Navigation
//

import Foundation
import RealmSwift


class CategoryObject: Object {
    
    @Persisted(primaryKey: true) var name: String
    
}

