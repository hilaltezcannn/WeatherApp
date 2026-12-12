import Foundation
import Observation
import MapKit

@Observable
final class WeatherViewModel {
    var weather: CurrentWeather?
    var hourlyWeather: HourlyWeather?
    var dailyWeather: DailyWeather?
    var isLoading = false
    var errorMessage: String?
    var selectedCity = City(name: "Ankara", latitude: 39.93, longitude: 32.86, id: 0, country: "Türkiye" ) { didSet { save() } }
    var searchResults: [City] = []
    private let locationManager = LocationManager()
    init () { load() }
    
    func fetchWeather() async {
        isLoading  = true
        errorMessage = nil
        
        let url = URL(string: "https://api.open-meteo.com/v1/forecast?latitude=\(selectedCity.latitude)&longitude=\(selectedCity.longitude)&current=temperature_2m,weather_code,wind_speed_10m&hourly=temperature_2m,weather_code,wind_speed_10m&forecast_hours=24&timezone=auto&daily=temperature_2m_max,temperature_2m_min,weather_code&forecast_days=7")!
        
        
        do {
            let (data, _) = try await
            URLSession.shared.data(from: url)
            let decoder = JSONDecoder()
            
            let response = try
            decoder.decode(WeatherResponse.self, from: data)
            weather = response.current
            hourlyWeather = response.hourly
            dailyWeather = response.daily
        }catch {
            errorMessage = "Hava durumu alınamadı 😕"
        }
        
        isLoading  = false
   }
    
    func searchCities(name: String) async {
        errorMessage = nil
        
        let url = URL(string: "https://geocoding-api.open-meteo.com/v1/search?name=\(name)&count=10&language=tr")!
        
        
        do {
            let (data, _) = try await
            URLSession.shared.data(from: url)
            let decoder = JSONDecoder()
            
            let response = try
            decoder.decode(CitySearchResponse.self, from: data)
            searchResults = response.results
        }catch {
            errorMessage = "Şehir bulunamadı 😕"
        }
     
    }
    func useMyLocation() async {
        isLoading = true
        guard let location = await
        locationManager.currentLocation() else {
            await fetchWeather()
            return
        }
        var placeName = "Konumum"
        if let request = MKReverseGeocodingRequest(location: location),
           let items = try? await request.mapItems,
           let name = items.first?.addressRepresentations?.cityName {
            placeName = name
        }
        
        selectedCity = City(name: placeName, latitude: location.coordinate.latitude, longitude: location.coordinate.longitude, id: -1, country: nil)
        await fetchWeather()
    }
    
    private func save() {
        if let data = try? JSONEncoder().encode(selectedCity) {
            UserDefaults.standard.set(data, forKey: "selectedCity")
        }
    }
    
    private func load() {
        guard let data = UserDefaults.standard.data(forKey: "selectedCity"), let saved = try?
                JSONDecoder().decode(City.self, from: data)
                else { return }
        selectedCity = saved
    }
    
    
    
    
    
}
