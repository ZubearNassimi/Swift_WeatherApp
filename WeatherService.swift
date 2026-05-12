//
//  WeatherService.swift
//  Zubear_Weather
//
//  Created by Zubear Nassimi on 2023-11-18.
//  id: 991 628 529

import Foundation

struct Weather: Decodable {
    let location: WeatherLocation
    let current: WeatherCurrent
}

struct WeatherLocation: Decodable {
    let name: String
    let country: String
}

struct WeatherCurrent: Decodable {
    let temp_c: Double
    let feelslike_c: Double
    let wind_kph: Double
    let wind_dir: String
    let humidity: Int
    let uv: Double
    let vis_km: Double
    let condition: WeatherCondition
}

struct WeatherCondition: Decodable {
    let text: String
}

class WeatherService {
    func fetchWeather(latitude: Double, longitude: Double, completion: @escaping (Weather?) -> Void) {
        let apiKey = "1dc4e9ceaece4ead94e142554231611"
        let urlString = "https://api.weatherapi.com/v1/current.json?key=\(apiKey)&q=\(latitude),\(longitude)"
        
        guard let url = URL(string: urlString) else {
            completion(nil)
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                completion(nil)
                return
            }
            
            let weatherResponse = try? JSONDecoder().decode(Weather.self, from: data)
            DispatchQueue.main.async {
                completion(weatherResponse)
            }
        }.resume()
    }
}
