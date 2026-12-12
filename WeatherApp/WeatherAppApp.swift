import SwiftUI

@main
struct WeatherAppApp: App {
    @State private var weatherVM = WeatherViewModel()
    var body: some Scene {
        WindowGroup {
            WeatherView()
                .environment(weatherVM)
        }
    }
}
