//
//  JokeManager.swift
//  JokesApp
//
//  Created by Anton Kruglov on 02.12.2026.
//

internal import Realm
import Foundation
import RealmSwift

class JokeManager {
    var service = JokeService()
    var jokes = [Joke]()
    
    func fetchJokeData(completion: @escaping (Result<String, Error>) -> Void) {
        guard let url = URL(string: "https://api.chucknorris.io/jokes/random") else { return }
        let decoder = JSONDecoder()
        service.fetchJoke(from: url) { result in
            switch result {
            case let .success(data):
                if let jokeResponse = try? decoder.decode(JokeResponse.self, from: data) {
                    self.saveJoke(jokeResponse)
                    DispatchQueue.main.async {
                        completion(.success(jokeResponse.value))
                    }
                } else {
                    completion(.failure(NSError(domain: "Parsing", code: -1, userInfo: nil)))
                }
            case let .failure(error):
                completion(.failure(error))
            }
        }
    }

    func saveJoke(_ response: JokeResponse) {
        guard let realm = try? Realm() else { return }
        if realm.object(ofType: Joke.self, forPrimaryKey: response.id) != nil {
            print("Such joke exists already")
            return
        }
        try? realm.write {
            let joke = Joke()
            joke.id = response.id
            joke.text = response.value
            joke.createdAt = Date()
            if let categories = response.categories {
                for catName in categories {
                    let category = realm.object(ofType: Category.self, forPrimaryKey: catName) ?? Category()
                    category.name = catName
                    realm.add(category, update: .modified)
                    joke.category = category
                }
            }
            realm.add(joke, update: .modified)
        }
    }

    func fetchJokesFromRealm() -> [Joke] {
        guard let realm = try? Realm() else { return [] }
        return Array(realm.objects(Joke.self))
    }

    func deleteJoke(index: Int) {
        guard let realm = try? Realm() else { return }
        try? realm.write {
            realm.delete(jokes[index])
        }
    }
}
