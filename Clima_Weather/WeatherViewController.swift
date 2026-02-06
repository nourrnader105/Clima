//
//  ViewController.swift
//  Clima_Weather
//
//  Created by mac on 02/02/2026.
//

import UIKit
import CoreLocation

class WeatherViewController: UIViewController {
    // MARK: - Outlets
    @IBOutlet weak var searchTextField: UITextField!
    @IBOutlet weak var cityLabel: UILabel!
    @IBOutlet weak var temperature: UILabel!
    @IBOutlet weak var conditionImageView: UIImageView!
     
    // MARK: - Properties
     var weatherManager = WeatherManager()
     let locationManager = CLLocationManager()
     
     

    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization() // user permission
        locationManager.requestLocation() // bring the location only once
        searchTextField.delegate  = self
    }

    @IBAction func locationPressed(_ sender: Any) {
        
        locationManager.requestLocation()
    }
    
    
}
   // MARK: - UITextFieldDelegate
extension WeatherViewController: UITextFieldDelegate {
    
    @IBAction func searchPressed(_ sender: UIButton) {
            searchTextField.endEditing(true)
        }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        searchTextField.endEditing(true)
    }
    func textFieldDidEndEditing(_ textField: UITextField) {
        // return what user typed
        if   let city =  searchTextField.text {
            
            Task {
                do {
                     //call engine -> bring weather
                    let weather =  try await weatherManager.getWeather(city:city)
                    
                    // update the screen w new data
                    self.temperature.text = weather.tempretureString
                    self.conditionImageView.image = UIImage(systemName:weather.conditionName)
                    self.cityLabel .text = weather.CityName
                }catch{
                    print("error : \(error)")
                }
            }
        }
        
        searchTextField.text = ""
    }
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        if textField .text != "" {
            return true
        }else{
            textField.placeholder = "type city name "
            return false
        }
    }
    
        }
// MARK: - CLLocationManagerDelegate
extension WeatherViewController : CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
            if let location = locations.last {
                locationManager.stopUpdatingLocation()
                let lat = location.coordinate.latitude
                let lon = location.coordinate.longitude
                Task {
                    do {
                        let weather = try await weatherManager.getWeather(lat: lat, lon: lon)
                                    
                            self.temperature.text = weather.tempretureString
                            self.conditionImageView.image = UIImage(systemName: weather.conditionName)
                            self.cityLabel.text = weather.CityName

                    } catch {
                            print("Error: \(error)")
                                }
                            }
                        }
                    }
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
            print("Location Error: \(error)")
        }
    }



