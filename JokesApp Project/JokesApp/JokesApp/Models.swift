//
//  Models.swift
//  JokesApp
//
//  Created by Anton Kruglov on 02.12.2026.
//

import Foundation
import RealmSwift

class Category: Object {
    @Persisted(primaryKey: true) var name: String = ""
    @Persisted var jokes: List<Joke>
}

class Joke: Object {
    @Persisted(primaryKey: true) var id: String = ""
    @Persisted var text: String = ""
    @Persisted var category: Category?
    @Persisted var createdAt: Date = Date()
}
