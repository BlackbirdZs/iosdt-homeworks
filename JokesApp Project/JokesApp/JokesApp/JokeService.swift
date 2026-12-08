//
//  JokeService.swift
//  JokesApp
//
//  Created by Anton Kruglov on 02.12.2026.
//

import Foundation

struct JokeResponse: Codable {
    let id: String
    let value: String
    let categories: [String]?
}

struct JokeService {
    func fetchJoke(from url: URL, completion: @escaping (Result<Data, Error>) -> Void) {
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode != 200 {
                let error = NSError(domain: "NetworkError", code: httpResponse.statusCode, userInfo: nil)
                completion(.failure(error))
                return
            }
            guard let data = data else {
                let error = NSError(domain: "Network", code: -1, userInfo: [NSLocalizedDescriptionKey: "No data"])
                completion(.failure(error))
                return
            }
            completion(.success(data))
        }
        task.resume()
    }
}
