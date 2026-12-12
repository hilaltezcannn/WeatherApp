import Foundation

struct City: Identifiable, Hashable, Codable {
    let name: String
    let latitude: Double
    let longitude: Double
    let id: Int
    let country: String?
    
}


struct CitySearchResponse: Decodable {
    let results: [City]
}
