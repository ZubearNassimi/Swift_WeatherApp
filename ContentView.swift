//
//  ContentView.swift
//  Zubear_Weather
//
//  Created by Zubear Nassimi on 2023-11-16.
//  id: 991 628 529

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var locationHelper: LocationHelper
        
        var body: some View {
            NavigationView {
                VStack {
                    if let weather = locationHelper.weather {
                        Text("City: \(weather.location.name)")
                        Text("Country: \(weather.location.country)")
                        Text("Temperature: \(weather.current.temp_c, specifier: "%.1f")°C")
                        Text("Feels Like: \(weather.current.feelslike_c, specifier: "%.1f")°C")
                        Text("Wind: \(weather.current.wind_kph, specifier: "%.1f") kph, \(weather.current.wind_dir)")
                        Text("Humidity: \(weather.current.humidity)%")
                        Text("UV Index: \(weather.current.uv, specifier: "%.1f")")
                        Text("Visibility: \(weather.current.vis_km, specifier: "%.1f") km")
                        Text("Condition: \(weather.current.condition.text)")
                    } else {
                        Text("Fetching weather...")
                    }
                }
                .navigationTitle("Zubear Nassimi")
                .padding()
            }
        }
}//struct

#Preview {
    ContentView().environmentObject(LocationHelper())
}
