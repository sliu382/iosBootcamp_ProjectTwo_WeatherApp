//
//  HourlyRowView.swift
//  iosBootcamp_ProjectTwo_WeatherApp
//
//  Created by Siyu Liu on 2/23/26.
//

import SwiftUI

struct HourlyRowView: View {
    //arrays for each hour
    let times_of_day = ["Now", "8:13AM", "9AM","10AM","11AM","12PM","1PM","2PM","3PM","4PM","5PM","6PM","7PM","8PM","9PM","10PM","11PM"]
    let weather_hourly = ["cloudy","cloudy","cloudy","partly sunny","partly sunny","partly sunny","sunny","sunny","sunny","sunny","cloudy","cloudy","cloudy","night","night","night","night"]
    let temperatures_hourly: [Int] = [45,48,53,57,62,70,79,77,68,65,63,55,50,47,49,48,48]
    
    //array of the future hours
    var upcoming_hours: [Hour] {
        var hours: [Hour] = []
        for i in 0..<times_of_day.count{
            let newHour = Hour(time: times_of_day[i],weather: weather_hourly[i], temperature:temperatures_hourly[i])
            hours.append(newHour)
        }
        return hours
    }
    
    
    
    /**
    Body View Code
     */
    var body: some View {
        ScrollView (.horizontal){
            HStack{
                ForEach(upcoming_hours) { hour in
                    HourlyForecastView(this_hour:hour)
                }
            }
        }
        .frame(width:300,alignment:.center)
        .padding()
        .background(RoundedRectangle(cornerRadius:15)
            .fill(.gray.opacity(0.4))
            .frame(width:350,height:125, alignment:.center))
    }
}

#Preview {
    HourlyRowView()
}


//let time: String
//let weather: String
//let temperature: Int
