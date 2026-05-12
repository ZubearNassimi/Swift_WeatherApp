//
//  LocationHelper.swift
//  Zubear_Weather
//
//  Created by Zubear Nassimi on 2023-11-16.
//  id: 991 628 529

import Foundation
import CoreLocation

class LocationHelper: NSObject, ObservableObject, CLLocationManagerDelegate {
    @Published var currentLocation: CLLocationCoordinate2D?
        @Published var weather: Weather?
        
        private let locationManager = CLLocationManager()
        private var weatherService = WeatherService()
        
        override init() {
            super.init()
            self.locationManager.delegate = self
            self.locationManager.desiredAccuracy = kCLLocationAccuracyBest
            self.locationManager.requestWhenInUseAuthorization()
            self.locationManager.startUpdatingLocation()
        }
        
        func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
            if let location = locations.last {
                DispatchQueue.main.async {
                    self.currentLocation = location.coordinate
                    self.weatherService.fetchWeather(latitude: location.coordinate.latitude,
                                                     longitude: location.coordinate.longitude) { weather in
                        self.weather = weather
                    }
                }
            }
        }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        if manager.authorizationStatus == .notDetermined {
            manager.requestWhenInUseAuthorization()
        } else if manager.authorizationStatus == .authorizedWhenInUse {
            manager.startUpdatingLocation()
        }
    }
}
