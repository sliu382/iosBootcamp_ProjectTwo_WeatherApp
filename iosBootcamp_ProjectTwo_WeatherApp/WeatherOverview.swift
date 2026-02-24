//
//  WeatherOverview.swift
//  iosBootcamp_ProjectTwo_WeatherApp
//
//  Created by Siyu Liu on 2/23/26.
//

import Foundation

struct WeatherOverview: Identifiable{
    let id = UUID()
    let location: String
    let temperature: Int
    let feels_like: Int
    let low_temperature: Int
    let high_temperature: Int
}
