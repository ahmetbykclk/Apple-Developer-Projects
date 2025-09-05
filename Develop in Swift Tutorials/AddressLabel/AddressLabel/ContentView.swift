//
//  ContentView.swift
//  AddressLabel
//
//  Created by Ahmet Büyükçelik on 2.07.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var street = ""
    @State private var city = ""
    @State private var country = ""
    
    var formattedAddress: String {
        if !street.isEmpty, !city.isEmpty, !country.isEmpty {
            "\(street), \(city), \(country)"
        } else {
            ""
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(formattedAddress)
                .font(.system(.title3, design: .rounded))
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(10)
                .foregroundColor(.blue)
            
            VStack {
                TextField("Street Address", text: $street)
                    .autocorrectionDisabled()
                
                TextField("City", text: $city)
                    .autocorrectionDisabled()
                
                TextField("Country", text: $country)
                    .autocorrectionDisabled()
            }
            .textFieldStyle(.roundedBorder)
            .font(.system(size: 18, weight: .medium, design: .default))
            .padding(.horizontal)
            .foregroundColor(.primary)
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
