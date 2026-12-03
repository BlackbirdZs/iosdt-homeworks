//
//  Models.swift
//  JokesApp
//
//  Created by Anton Kruglov on 02.12.2026.
//

import Foundation
import RealmSwift

class Category: Object {
    @Persisted var id: String = ""
    @Persisted var jokes: List<Joke>
    override nonisolated static func primaryKey() -> String? {
        return "id"
    }
}

class Joke: Object {
    @Persisted var id: String = ""
    @Persisted var text: String = ""
    @Persisted var category: Category?
    @Persisted var created: Date = Date()
    override nonisolated static func primaryKey() -> String? {
        return "id"
    }
}
