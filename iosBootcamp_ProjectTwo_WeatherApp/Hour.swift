//
//  Hour.swift
//  iosBootcamp_ProjectTwo_WeatherApp
//
//  Created by Siyu Liu on 2/23/26.
//

import Foundation

struct Hour: Identifiable {
    let id = UUID()
    let time: String
    let weather: String
    let temperature: Int
}
