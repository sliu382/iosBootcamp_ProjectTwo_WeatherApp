//
//  WeatherSummaryView.swift
//  iosBootcamp_ProjectTwo_WeatherApp
//
//  Created by Siyu Liu on 2/23/26.
//

import SwiftUI

struct WeatherSummaryView: View {
    let overview: WeatherOverview
    
    var body: some View {
        VStack (alignment:.center){
            HStack{
                Image(systemName:"pointer.arrow.ipad")
                    .scaleEffect(x:-1)
                    .font(Font.largeTitle)
                Text("Home")
                    .font(.system(size:26,weight:.bold))
            }
            
            
            Text(overview.location)
                .font(.system(size: 35, weight: .bold, design: .default))
            
            HStack(spacing:0){
                Text(String(overview.temperature))
                    .frame(width:90,alignment:.center)
                Text("°")
            }
            .offset(x:12)
            .font(.system(size: 70, weight: .bold, design: .default))
            .padding(0)
            
            
            Text("Feels Like: " + String(overview.feels_like) + "°")
                .font(.system(size: 25, weight: .bold, design: .default))
                .foregroundStyle(.gray)
            HStack{
                Text("H:"+String(overview.high_temperature))
                Text("L:"+String(overview.low_temperature))
            }
            .font(.system(size: 25, weight: .bold, design: .default))
            
        }
        .foregroundStyle(.white)
        //.background(.black)
    }
}

#Preview {
    let overview1 = WeatherOverview(location: "Chapel Hill", temperature: 45, feels_like: 43, low_temperature: 45, high_temperature: 79)
    WeatherSummaryView(overview:overview1)
}

//let location: String
//let temperature: Int
//let feels_like: Int
//let high_temperature: Int
//let low_temperature: Int
