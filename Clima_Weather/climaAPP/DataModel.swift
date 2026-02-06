//
//  DataModel.swift
//  Clima_Weather
//
//  Created by mac on 03/02/2026.
//

import Foundation
struct WeatherData : Decodable {
    let name : String
    let main : Main
    let weather : [Weather]
}
struct Main : Decodable {
    let temp : Double
}
struct Weather : Decodable {
    let id : Int
}
