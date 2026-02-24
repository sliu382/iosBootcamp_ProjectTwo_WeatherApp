//
//  WeeklyForecastView.swift
//  iosBootcamp_ProjectTwo_WeatherApp
//
//  Created by Siyu Liu on 2/23/26.
//

import SwiftUI

struct WeeklyForecastView: View {
//    let day: String
//    let weather: String
//    let low_temperature: Int
//    let high_temperature: Int
    let this_day: Day
    
    var imageName: String {
        if (this_day.weather == "sunny") {
            return "sun.max.fill"
        } else if (this_day.weather == "rainy") {
            return "cloud.rain.fill"
        } else if (this_day.weather == "snow") {
            return "cloud.snow.fill"
        } else if (this_day.weather == "thunderstorm") {
            return "cloud.bolt.rain.fill"
        } else if (this_day.weather == "cloudy") {
            return "cloud.fill"
        } else if (this_day.weather == "partly sunny") {
            return "cloud.sun.fill"
        } else {
            return "cloud.fill"
        }
    }
    
    var body: some View {
        
        HStack {
            Text(this_day.day)
                .frame(width:70, alignment:.leading)
                .font(Font.title3.bold())
            Image(systemName:imageName)
                .frame(width:50)
                .font(Font.title3.bold())
            Text(String(this_day.low_temperature) + "°" )
                .font(Font.title3.bold())
            
            //Temperature Bar
            ZStack (alignment:.leading){
                
                
                //base bar
                RoundedRectangle(cornerRadius: 20)
                    //.fill(gradient)
                    .fill(LinearGradient(
                        gradient: Gradient(stops:[
                            .init(color:.blue, location:0.0),
                            .init(color: .yellow, location:0.4),
                            .init(color:.orange, location: 0.9),
                            .init(color:.red, location:1.0)
                        ]),startPoint:.leading,endPoint:.trailing))
                    .frame(width:100,height:10)
                
                //leading gray bar
                RoundedRectangle(cornerRadius: 20)
                    //Linear gradient for starting gray bar
                    .fill(LinearGradient(colors:[.gray.opacity(1.0),.gray.opacity(0.1)],startPoint:.leading,endPoint:.trailing))
                    .frame(width:(CGFloat(this_day.low_temperature)-20),height:10)
                
                //trailing gray bar
                HStack {
                    Spacer()
                    RoundedRectangle(cornerRadius: 20)
                        //Linear gradient for ending gray bar
                        .fill(LinearGradient(colors:[.gray.opacity(0.1),.gray.opacity(1.0)],startPoint:.leading,endPoint:.trailing))
                        .frame(width: (100-CGFloat(this_day.high_temperature)-10),height:10, alignment:.trailing)
                }
                .frame(width:100, height:10)
                
            }
            
            
            Text(String(this_day.high_temperature) + "°" )
                .font(Font.title3.bold())

        }
        .padding(5)
        .frame(maxWidth:.infinity)
        .foregroundStyle(.white)
        //.background(.black)
    }
}

#Preview {
    let day: String = "Today"
    let weather: String = "cloudy"
    let low_temperature: Int = 40
    let high_temperature: Int = 70
    let day1 = Day(day:day,weather:weather,low_temperature:low_temperature,high_temperature:high_temperature)
    WeeklyForecastView(this_day:day1)
    WeeklyForecastView(this_day:Day(day:"Tue",weather:"rainy",low_temperature:20,high_temperature:50))
}
