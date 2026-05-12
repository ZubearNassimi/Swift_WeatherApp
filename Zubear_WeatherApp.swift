//
//  Zubear_WeatherApp.swift
//  Zubear_Weather
//
//  Created by Zubear Nassimi on 2023-11-16.
//  id: 991 628 529

import SwiftUI

@main
struct Zubear_WeatherApp: App {
    
    let locationHelper = LocationHelper()
    
    var body: some Scene {
        WindowGroup {
            ContentView().environmentObject(LocationHelper())
        }
    }
}
