import SwiftUI

struct CitySearchView: View {
    @Environment(WeatherViewModel.self) private
    var weatherVM
    @Environment(\.dismiss) private var dismiss
    @State private var searchText = ""
    var body: some View {
        NavigationStack {
            List (weatherVM.searchResults) { city in
                Button {
                    weatherVM.selectedCity = city
                      Task { await
                          weatherVM.fetchWeather() }
                    dismiss()
                  } label: {
                    VStack(alignment: .leading) {
                        Text(city.name)
                        Text(city.country ?? "")
                            .foregroundStyle(.secondary)
                    }
                }
            }
                .searchable(text: $searchText, prompt: "Şehir ara")
                .onSubmit(of: .search) {
                    Task { await weatherVM.searchCities(name: searchText) }
                }
            
           
        }
    }
}

#Preview {
    CitySearchView()
        .environment(WeatherViewModel())
}
