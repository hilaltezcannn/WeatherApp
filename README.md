# WeatherApp 🌤️

In my weather app, the main screen shows the weather for the user's current location. Users can also search for the weather in any city using the search button. The app also offers a 24-hour forecast and a 7-day forecast.

## Screenshots

| My Location | City Search | Selected City |
| :---: | :---: | :---: |
| <img src="Screenshots/home.png" width="250"> | <img src="Screenshots/search.png" width="250"> | <img src="Screenshots/city.png" width="250"> |

## Features

- 📍 **Current location**: opens with the weather for where you are, and shows the place name
- 🔍 **City search**: find any city in the world and see its weather
- ⏰ **24-hour forecast**: temperature, weather icon and wind speed for each hour
- 📅 **7-day forecast**: daily low and high temperatures with day names
- 💾 **Remembers your city**: the last selected city is saved between launches

## Tech Stack

- **SwiftUI** with the **MVVM** pattern and `@Observable`
- **async/await** and `URLSession` for networking
- **Codable** with `CodingKeys` for JSON parsing
- **CoreLocation** for the user's location and **MapKit** for the place name
- **UserDefaults** for saving the selected city
- [Open-Meteo API](https://open-meteo.com) for weather and city search (no API key needed)

## Getting Started

1. Clone the repository
2. Open `WeatherApp.xcodeproj` in Xcode
3. Run the app on a simulator or device (`⌘R`)

> In the simulator, set a location from Xcode's debug bar to see the "My Location" feature.
