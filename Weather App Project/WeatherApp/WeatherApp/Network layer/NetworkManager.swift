//
//  NetworkManager.swift
//  WeatherApp
//
//  Created by Anton Kruglov on 23.12.2026.
//

import Foundation

    protocol NetworkManager {
        func getCity(text: String, completion: @escaping(Result<CityCodable, NetworkError>) -> Void)
        func getWeather(lon: Double, lat: Double, completion: @escaping(Result<WeatherList, NetworkError>) -> Void)
    }

    enum NetworkError: Error {
        case noData
        case serverError
        case parsingError
        case cityNotFound
        case invalidUrl
    }

    struct CityCodable: Codable {
        let name: String
        let lat: Double
        let lon: Double
        
        enum CodingKeys: String, CodingKey {
            case name
            case lat
            case lon
        }
    }

    struct MainClass: Codable {
        let temp: Double
    }

    struct List: Codable {
        let dt: Int
        let main: MainClass
    }

    struct WeatherList: Codable {
        let list: [List]
    }
    
final class NetworkManagerImplementation: NetworkManager {
    func getWeather(lon: Double, lat: Double, completion: @escaping (Result<WeatherList, NetworkError>) -> Void) {
        guard let url = URL(string: "https://api.openweathermap.org/data/2.5/forecast?lat=\(lat)&lon=\(lon)&appid=\(ApiKeys.apiKey)") else {
            DispatchQueue.main.async {
                completion(.failure(.invalidUrl))
            }
            return
        }
        URLSession.shared.dataTask(with: url) { (data, response, error) in
            if error != nil {
                DispatchQueue.main.async {
                    completion(.failure(.serverError))
                }
                return
            }
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode != 200 {
                DispatchQueue.main.async {
                    completion(.failure(.serverError))
                }
                return
            }
            guard let data else {
                DispatchQueue.main.async {
                    completion(.failure(.noData))
                }
                return
            }
            do {
                let weatherList = try JSONDecoder().decode(WeatherList.self, from: data)
                DispatchQueue.main.async {
                    completion(.success(weatherList))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(.parsingError))
                }
            }
        } .resume()
    }

    func getCity(text: String, completion: @escaping(Result<CityCodable, NetworkError>) -> Void) {
        guard let url = URL(string: "https://api.openweathermap.org/geo/1.0/direct?q=\(text)&appid=\(ApiKeys.apiKey)") else {
            DispatchQueue.main.async {
                completion(.failure(.invalidUrl))
            }
            return
        }
        URLSession.shared.dataTask(with: url) { (data, response, error) in
            if error != nil {
                DispatchQueue.main.async {
                    completion(.failure(.serverError))
                }
                return
            }
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode != 200 {
                DispatchQueue.main.async {
                    completion(.failure(.serverError))
                }
                return
            }
            guard let data else {
                DispatchQueue.main.async {
                    completion(.failure(.noData))
                }
                return
            }
            do {
                let citiesCodable = try JSONDecoder().decode([CityCodable].self, from: data)
                guard let cityCodable = citiesCodable.first else {
                    DispatchQueue.main.async {
                        completion(.failure(.cityNotFound))
                    }
                    return
                }
                DispatchQueue.main.async {
                    completion(.success(cityCodable))
                }
            } catch {
                DispatchQueue.main.async {
                    completion(.failure(.parsingError))
                }
            }
        } .resume()
    }
}
