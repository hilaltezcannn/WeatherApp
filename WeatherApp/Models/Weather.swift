import Foundation

struct WeatherResponse: Decodable {
    let current: CurrentWeather
    let hourly: HourlyWeather
    let daily: DailyWeather
}
struct CurrentWeather: Decodable {
    let temperature2m: Double
    let weatherCode: Int
    let windSpeed10m: Double
    enum CodingKeys: String, CodingKey {
        case temperature2m = "temperature_2m"
        case weatherCode = "weather_code"
        case windSpeed10m = "wind_speed_10m"
    }
    
    var emoji: String {
        switch weatherCode {
        case 0: "☀️"
        case 1...3: "⛅️"
        case 45...48: "🌫️"
        case 51...67: "🌧️"
        case 71...77: "❄️"
        case 80...82: "🌦️"
        case 95...99: "⛈️"
        default: "🌡️"
        }
    }
    var description: String {
        switch weatherCode {
        case 0: "Açık"
        case 1...3: "Parçalı Bulutlu"
        case 45...48: "Sisli"
        case 51...67: "Yağmurlu"
        case 71...77: "Karlı"
        case 80...82: "Sağanak"
        case 95...99: "Fırtına"
        default: "Bilinmiyor"
            
        }
    }
}
    struct HourlyWeather: Decodable {
        let time: [String]
        let temperature2m: [Double]
        let weatherCode: [Int]
        let windSpeed10m: [Double]
        
        enum CodingKeys: String, CodingKey {
            case time
            case temperature2m = "temperature_2m"
            case weatherCode = "weather_code"
            case windSpeed10m = "wind_speed_10m"
        }
    }

func weatherEmoji(code: Int) -> String {
    switch code {
        case 0: "☀️"
        case 1...3: "⛅️"
        case 45...48: "🌫️"
        case 51...67: "🌧️"
        case 71...77: "❄️"
        case 80...82: "🌦️"
        case 95...99: "⛈️"
        default: "🌡️"
        }

    }
func dayName(from text: String) -> String {
    let input = DateFormatter()
    input.dateFormat = "yyyy-MM-dd"
    guard let date = input.date(from: text) else { return text }
    if Calendar.current.isDateInToday(date) { return "Bugün" }
    let output = DateFormatter()
    output.locale = Locale(identifier: "tr_TR")
    output.dateFormat = "EEEE"
    return output.string(from: date)
}
 
struct DailyWeather: Decodable {
    let day: [String]
    let weatherCode: [Int]
    let maxTemp: [Double]
    let minTemp: [Double]
    
    enum CodingKeys: String, CodingKey {
        case day = "time"
        case weatherCode = "weather_code"
        case maxTemp = "temperature_2m_max"
        case minTemp = "temperature_2m_min"
    }
    
}
    
    
    

