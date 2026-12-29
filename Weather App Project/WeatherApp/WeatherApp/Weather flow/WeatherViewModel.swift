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
    var dayForecasts: [DayForecast] = []

    func loadWeather(for city: City) {
        self.city = city
        weather = coreDataManager.fetchWeather(for: city)
        dayForecasts = groupedByDay(weather: weather)
        onWeatherUpdated?()
        networkManager.getWeather(lon: city.lon, lat: city.lat, completion: { [weak self]
            result in guard let self else { return }
                switch result {
                case let .success(weatherList):
                    self.weatherList = weatherList
                    self.coreDataManager.saveWeatherList(weatherList, for: city)
                    self.weather = self.coreDataManager.fetchWeather(for: city)
                    self.dayForecasts = self.groupedByDay(weather: self.weather)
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
        return min(isShowing25Days ? 25 : 7, dayForecasts.count)
    }

    func weatherForDay(at index: Int) -> DayForecast? {
        guard index >= 0, index < dayForecasts.count else { return nil }
        return dayForecasts[index]
    }

    func groupedByDay(weather: [Weather]) -> [DayForecast] {
        let grouped = Dictionary(grouping: weather) { item in
            Calendar.current.startOfDay(for: item.date ?? Date())
        }
        return grouped.map { day, items in
            DayForecast(
                date: day,
                tempMin: items.map(\.tempMin).min() ?? 0,
                tempMax: items.map(\.tempMax).max() ?? 0,
                description: items.first?.weatherDescription ?? "",
                icon: items.first?.weatherIcon ?? "",
                pop: items.map(\.pop).max() ?? 0
            )
        }.sorted(by: { $0.date < $1.date })
    }
}
