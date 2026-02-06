//
//  WeatherManager.swift
//  Clima_Weather
//
//  Created by mac on 03/02/2026.
//

import Foundation
import CoreLocation


// why struct not calss -> beacause managers donnt keep the state , struct is light and fast on stack memory , thread safe because values are transfer by copying ( value typr )
struct WeatherManager {
    
    //The URL Construction
    let WeatherUrl = "https://api.openweathermap.org/data/2.5/weather?appid=32cd5b5deacbe1b7b814420cdefc37dd&units=metric"
    
    
    //Method Overloading
    func getWeather (city:String) async throws -> WeatherModel {
        let urlString = "\(WeatherUrl)&q=\(city)"
        return try await performRequest(urlString: urlString)
    }
    
    
  
    func getWeather(lat: CLLocationDegrees, lon: CLLocationDegrees) async throws -> WeatherModel {
            let urlString = "\(WeatherUrl)&lat=\(lat)&lon=\(lon)"
            return try await performRequest(urlString: urlString)
        }
    
    
    //Encapsulation-> private
    private func performRequest(urlString: String) async throws -> WeatherModel {
         //URL Validation
            guard let url = URL(string: urlString) else {
                throw URLError(.badURL)
            }
            
         //  Network Call
            let (data, _) = try await URLSession.shared.data(from: url)
        //Parsing/Decoding
            let decodedData = try JSONDecoder().decode(WeatherData.self, from: data)
        
        //Mapping
            let id = decodedData.weather[0].id
            let temp = decodedData.main.temp
            let name = decodedData.name
            

        return WeatherModel(conditionId: id, CityName: name, tempreture: temp)
        }
    }

