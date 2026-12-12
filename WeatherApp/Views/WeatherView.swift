import SwiftUI


struct WeatherView: View {
    @Environment(WeatherViewModel.self) private var weatherVM
    @State private var showSearch = false
var body: some View {
    ZStack {
        LinearGradient(colors: [.blue, .cyan], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
        ScrollView {
        VStack(spacing: 12) {
            if weatherVM.isLoading {
                ProgressView()
                    .tint(.white)
            } else if let weather = weatherVM.weather {
                if weatherVM.selectedCity.id == -1 {
                    Label("Konumum", systemImage: "location.fill")
                        .font(.caption)
                }
                Text("\(weatherVM.selectedCity.name)")
                    .font(.largeTitle)
                    .fontWeight(.medium)
                
                Text(weather.emoji)
                    .font(.system(size: 100))
                Text("\(weather.temperature2m, specifier: "%.0f")°")
                    .font(.system(size: 80, weight: .thin))
                Text(weather.description)
                    .font(.title3)
                Text("💨 \(weather.windSpeed10m, specifier: "%.1f") km/s")
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(.ultraThinMaterial, in: Capsule())
                if let hourly = weatherVM.hourlyWeather {
                    ScrollView(.horizontal) {
                        HStack(spacing: 20) {
                            ForEach(0..<hourly.time.count, id: \.self) { i in
                                VStack {
                                    Text(hourly.time[i].suffix(5))
                                    Text(weatherEmoji(code: hourly.weatherCode[i]))
                                    Text("\(hourly.temperature2m[i], specifier: "%.0f")°")
                                    Text("\(hourly.windSpeed10m[i], specifier: "%.1f") km/s")
                                    
                                }
                            }
                        }
                    }
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
                    .padding(.horizontal)
                }
                if let daily = weatherVM.dailyWeather {
                    VStack(spacing: 12) {
                        ForEach(0..<daily.day.count, id: \.self) { i in
                            HStack {
                                Text(dayName(from: daily.day[i]))
                                Text(weatherEmoji(code: daily.weatherCode[i]))
                                Text("\(daily.minTemp[i], specifier: "%.0f")°")
                                Spacer()
                                Text("\(daily.maxTemp[i], specifier: "%.0f")°")
                            }
                        }
                    }
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
                    .padding(.horizontal)
                }
                
            } else if let errorMessage = weatherVM.errorMessage {
                Text(errorMessage)
            }
        }
        .foregroundStyle(.white)
    }
    }
    .safeAreaInset(edge: .bottom) {
        Button {
            showSearch = true
        } label: {
            Label("Şehir ara", systemImage: "magnifyingglass")
                .foregroundStyle(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(.ultraThinMaterial, in: Capsule())
        }
    }
    .task {
        await weatherVM.useMyLocation()
    }
    .sheet(isPresented: $showSearch) {
        CitySearchView()
    }
    }
}

#Preview {
    WeatherView()
        .environment(WeatherViewModel())
}
