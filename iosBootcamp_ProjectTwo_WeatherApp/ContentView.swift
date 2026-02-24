//
//  ContentView.swift
//  iosBootcamp_ProjectTwo_WeatherApp
//
//  Created by Siyu Liu on 2/22/26.
//

import SwiftUI

struct ContentView: View {
    
    
    var body: some View {
        VStack(spacing:30){
            let overview1 = WeatherOverview(location: "Chapel Hill", temperature: 45, feels_like: 43, low_temperature: 45, high_temperature: 79)
            
            WeatherSummaryView(overview:overview1)
            HourlyRowView()
            WeeklyRowView()
        }
        .padding(70)
        .background(Image("ios_weather_app_bg")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            .frame(maxWidth: .infinity,maxHeight:.infinity))
    }
}

#Preview {
    ContentView()
}
