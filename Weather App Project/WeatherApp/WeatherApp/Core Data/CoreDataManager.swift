//
//  CoreDataManager.swift
//  WeatherApp
//
//  Created by Anton Kruglov on 23.12.2026.
//

import CoreData
import Foundation

final class CoreDataManager {
    static let shared = CoreDataManager()
    var cities: [City] = []
    var citiesChangesBlock: (() -> Void)?

    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "WeatherApp")
        container.loadPersistentStores(completionHandler: { _, error in
            if let error = error as NSError? {
                print("Fatal error: \(error), \(error.userInfo)")
            }
        })
        return container
    }()
    
    var viewContext: NSManagedObjectContext {
        persistentContainer.viewContext
    }

    func saveCity(cityCodable: CityCodable) {
        let request: NSFetchRequest<City> = City.fetchRequest()
        request.predicate = NSPredicate(format: "name == %@ AND lat == %f AND lon == %f", cityCodable.name, cityCodable.lat, cityCodable.lon)
        let existingCity = try? viewContext.fetch(request)

        if let existingCity, !existingCity.isEmpty {
            return
        }

        do {
            let city = City(context: viewContext)
            city.name = cityCodable.name
            city.lat = cityCodable.lat
            city.lon = cityCodable.lon
            try viewContext.save()
        } catch {
            print("Error: \(error.localizedDescription)")
        }
    }

    func fetchCities() -> [City] {
        let request: NSFetchRequest<City> = City.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "name", ascending: true)]
        return (try? viewContext.fetch(request)) ?? []
    }

    func deleteCity(_ city: City) {
        viewContext.delete(city)
        try? viewContext.save()
    }
    
    func setSelectedCity(_ city: City) {
        let request: NSFetchRequest<City> = City.fetchRequest()
        let cities = (try? viewContext.fetch(request)) ?? []
        for item in cities {
            item.isSelected = (item == city)
        }
        try? viewContext.save()
    }

    func saveWeatherList(_ weatherList: WeatherList, for city: City) {
        let request: NSFetchRequest<Weather> = Weather.fetchRequest()
        request.predicate = NSPredicate(format: "city == %@", city)
        let oldWeathers = (try? viewContext.fetch(request)) ?? []
        for old in oldWeathers {
            viewContext.delete(old)
        }

        for list in weatherList.list {
            let weather = Weather(context: viewContext)
            weather.date = Date(timeIntervalSince1970: TimeInterval(list.dt))
            weather.temp = list.main.temp
            weather.feelsLike = list.main.feelsLike
            weather.humidity = Int64(list.main.humidity)
            weather.tempMax = list.main.tempMax
            weather.tempMin = list.main.tempMin
            weather.windSpeed = list.wind.speed
            weather.windDeg = Int64(list.wind.deg)
            weather.pop = list.pop
            weather.clouds = Int64(list.clouds.all)
            weather.weatherDescription = list.weather.first?.description ?? ""
            weather.weatherIcon = list.weather.first?.icon ?? ""
            weather.weatherMain = list.weather.first?.main ?? ""
            let cityInContext = viewContext.object(with: city.objectID) as! City
            weather.city = cityInContext
        }
        do {
            city.country = weatherList.city.country
            city.timezone = Int64(weatherList.city.timezone)
            city.sunrise = Int64(weatherList.city.sunrise)
            city.sunset = Int64(weatherList.city.sunset)
            try viewContext.save()
        } catch {
            print("Error: \(error.localizedDescription)")
        }
    }

    func fetchWeather(for city: City) -> [Weather] {
        let request: NSFetchRequest<Weather> = Weather.fetchRequest()
        request.predicate = NSPredicate(format: "city == %@", city)
        request.sortDescriptors = [NSSortDescriptor(key: "date", ascending: true)]
        return (try? viewContext.fetch(request)) ?? []
    }
}
