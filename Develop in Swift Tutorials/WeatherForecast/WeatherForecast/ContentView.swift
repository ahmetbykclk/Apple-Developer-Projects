//
//  ContentView.swift
//  WeatherForecast
//
//  Created by Ahmet Büyükçelik on 1.07.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            WeekForecast()
            
            ScrollView(.horizontal) {
                HStack {
                    DayForecast(day: "Mon", isRainy: false, high: 30, low: 20)
                    
                    DayForecast(day: "Tue", isRainy: true, high: 25, low: 16)
                    
                    DayForecast(day: "Wed", isRainy: true, high: 20, low: 10)
                    
                    DayForecast(day: "Thu", isRainy: true, high: 22, low: 13)
                    
                    DayForecast(day: "Fri", isRainy: false, high: 24, low: 15)
                    
                    DayForecast(day: "Sat", isRainy: false, high: 28, low: 17)
                    
                    DayForecast(day: "Sun", isRainy: false, high: 32, low: 21)
                }
            }
        }
    }
}

struct DayForecast: View {
    let day: String
    let isRainy: Bool
    let high: Int
    let low: Int
    
    var iconName: String {
        if isRainy {
            "cloud.rain.fill"
        } else {
            "sun.max.fill"
        }
    }
    
    var iconColor: Color {
        if isRainy {
            .blue
        } else {
            .yellow
        }
    }
    
    var highColor: Color {
        if high > 29 {
            .red
        } else {
            .black
        }
    }
    
    var body: some View {
        VStack {
            Text(day)
                .font(Font.title2)
            
            Image(systemName: iconName)
                .foregroundStyle(iconColor)
                .font(Font.largeTitle)
                .padding(5)
            
            Text("High: \(high)ºC")
                .fontWeight(Font.Weight.semibold)
                .foregroundStyle(highColor)
            
            Text("Low: \(low)ºC")
                .fontWeight(Font.Weight.medium)
                .foregroundStyle(Color.secondary)
        }
        .padding()
    }
}

struct WeekForecast: View {
    var body: some View {
        VStack {
            Text("Summary of the week")
                .font(.title)
                .padding()
            
            Text("Date: July 1-7")
            
            Text("Average Low : 16")
            
            Text("Average High : 25")
            
            Text("Rainy Days: 3")
            
            Text("Sunny Days: 4")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
