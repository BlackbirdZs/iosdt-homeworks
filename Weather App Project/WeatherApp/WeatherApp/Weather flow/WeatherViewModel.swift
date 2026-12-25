//
//  WeatherViewModel.swift
//  WeatherApp
//
//  Created by Anton Kruglov on 23.12.2026.
//

import Foundation

final class WeatherViewModel {
    private let networkManager: NetworkManager = NetworkManagerImplementation()
    private let coreDataManager = CoreDataManager.shared
    var weatherList: WeatherList?
    var weather: [Weather] = []
    var city: City?
    var isShowing25Days: Bool = false
    var onWeatherUpdated: (() -> Void)?
    var onError: (() -> Void)?
    
    func loadWeather(for city: City) {
        self.city = city
        weather = coreDataManager.fetchWeather(for: city)
        onWeatherUpdated?()
        networkManager.getWeather(lon: city.lon, lat: city.lat, completion: { [weak self]
            result in guard let self else { return }
                switch result {
                case let .success(weatherList):
                    self.weatherList = weatherList
                    self.coreDataManager.saveWeatherList(weatherList, for: city)
                    self.weather = self.coreDataManager.fetchWeather(for: city)
                    self.onWeatherUpdated?()
                case .failure:
                    self.onError?()
                }
        }
        )
    }

    func addCity(text: String) {
        networkManager.getCity(text: text) { [weak self] result in guard let self else { return }
            switch result {
            case let .success(cityCodable):
                self.coreDataManager.saveCity(cityCodable: cityCodable)
                let cities = self.coreDataManager.fetchCities()
                for city in cities {
                    if city.name == cityCodable.name && city.lat == cityCodable.lat && city.lon == cityCodable.lon {
                        self.coreDataManager.setSelectedCity(city)
                        self.loadWeather(for: city)
                        break
                    }
                }
            case .failure:
                self.onError?()
            }
        }
    }

    func toggleDays() {
        isShowing25Days.toggle()
        onWeatherUpdated?()
    }

    func numberOfDays() -> Int {
        return isShowing25Days ? 25 : 7
    }

    //fix later
    func weatherForDay(at index: Int) -> Weather? {
        guard index >= 0, index < weather.count else { return nil }
        return weather[index]
    }
}
