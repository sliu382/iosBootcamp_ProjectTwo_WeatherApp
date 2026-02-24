//
//  HourlyForecastView.swift
//  iosBootcamp_ProjectTwo_WeatherApp
//
//  Created by Siyu Liu on 2/22/26.
//
 
import SwiftUI

struct HourlyForecastView: View {
    let this_hour: Hour
    
    var imageName: String {
        if (this_hour.weather == "sunny") {
            return "sun.max.fill"
        } else if (this_hour.weather == "rainy") {
            return "cloud.rain.fill"
        } else if (this_hour.weather == "snow") {
            return "cloud.snow.fill"
        } else if (this_hour.weather == "thunderstorm") {
            return "cloud.bolt.rain.fill"
        } else if (this_hour.weather == "cloudy") {
            return "cloud.fill"
        } else if (this_hour.weather == "partly sunny") {
            return "cloud.sun.fill"
        } else {
            return "cloud.fill"
        }
    }
    
    
    var body: some View {
        VStack {
            Text(this_hour.time)
                .padding(1)
                .font(.system(size:16, weight:.bold))
            
            //weather icons
            Image(systemName: imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30, alignment: .center)
                
            
            HStack{
                Text(String(this_hour.temperature) + "°")
                    .font(.system(size:16, weight:.bold))
            }
            .padding(3)
            
        }
        .foregroundStyle(.white)
    }
}

    
#Preview {
    let time = ["Now", "7am"]
    let weather = ["sunny", "partly sunny"]
    let temperature = [40,25]
    
    let hour1 = Hour(time: time[0], weather: weather[0], temperature: temperature[0])
    let hour2 = Hour(time: time[1], weather: weather[1], temperature: temperature[1])
    HStack{
        HourlyForecastView(this_hour:hour1)
        HourlyForecastView(this_hour:hour2)
    }
}
