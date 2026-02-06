//
//  WeatherModel.swift
//  Clima_Weather
//
//  Created by mac on 03/02/2026.
//

import Foundation
 // data that we will actully will use in the app 
struct WeatherModel {
    let conditionId : Int
    let CityName : String
    let tempreture : Double
    
    var conditionName: String {
        switch conditionId {
        case 200...232: return "cloud.bolt"
        case 300...321: return "cloud.drizzle"
        case 500...531: return "cloud.rain"
        case 600...622: return "cloud.snow"
        case 701...781: return "cloud.fog"
        case 800:       return "sun.max"
        case 801...804: return "cloud.fill"
        default:        return "cloud"
        }
    }
    var tempretureString: String{
        return String(format: "%.1f", tempreture)
    }
}



