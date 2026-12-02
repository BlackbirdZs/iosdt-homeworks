//
//  JokeManager.swift
//  JokesApp
//
//  Created by Anton Kruglov on 02.12.2026.
//

//import Foundation
//
//class JokeManager {
//    let service = JokeService()
//    
//    func fetchJokeData() {
//        guard let url = URL(string: "https://api.chucknorris.io/jokes/random") else { return }
//        let decoder = JSONDecoder()
//        service.fetchJoke(from: url) { result in
//            switch result {
//            case let .success(data):
//                if let joke = try? decoder.decode(Joke.self, from: data) {
//                    DispatchQueue.main.async {
//                        mainVc.jokeLabel.text = joke.self
//                    }
//                }
//            }
//            
//            
//            
//            
//            
//            
//        }
// 
//    }
//    
//    
//    
//    
//    
//    
//    
//    
//    
//    
//}
