//
//  WeeklyRowView.swift
//  iosBootcamp_ProjectTwo_WeatherApp
//
//  Created by Siyu Liu on 2/23/26.
//

import SwiftUI

struct WeeklyRowView: View {
    
    //arrays of each status
    let day_name = ["Today","Tue","Wed","Thu","Fri","Sat","Sun","Mon","Tue","Wed"]
    let weather_status = ["sunny","cloudy","partly sunny","rainy","rainy","thunderstorm","sunny","snow","sunny","partly cloudy"]
    let low_temps: [Int] = [45,32,37,48,40,34,39,14,31,46]
    let high_temps: [Int] = [79,60,56,63,55,56,69,32,57,64]
    
    //array of days
    var upcoming_days: [Day] {
        var days: [Day] = []
        for i in 0..<day_name.count{
            let newDay = Day(day:day_name[i], weather: weather_status[i], low_temperature:low_temps[i], high_temperature: high_temps[i])
            days.append(newDay)
        }
        return days
    }
    
    
    /****
     Actual View here
     */
    var body: some View {
        ScrollView (.vertical){
            VStack{
                HStack{
                    Image(systemName:"calendar")
                    Text("10-Day Forecast")
                        .frame(alignment:.trailing)
                    Spacer()
                }
                .frame(width:320)
                .foregroundStyle(.white)
                .font(.system(size: 18, weight: .bold, design: .default))
                Divider()
                ForEach(upcoming_days) { day in
                    WeeklyForecastView(this_day:day)
                    Divider()
                        .frame(width:350)
                }
    
            }
        }
        .frame(width:300,height:300,alignment:.center)
        .padding()
        .background(RoundedRectangle(cornerRadius:15)
            .fill(.gray.opacity(0.4))
            .frame(width:350, height:320,alignment:.center))
    }
}

#Preview {
    WeeklyRowView()
}


//let day: String
//let weather: String
//let low_temperature: Int
//let high_temperature: Int
//imagename
