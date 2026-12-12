import CoreLocation

final class LocationManager {
    private let manager = CLLocationManager()
    
    func currentLocation() async -> CLLocation? {
        manager.requestWhenInUseAuthorization()
        do {
            for try await update in
                    CLLocationUpdate.liveUpdates() {
                if let location = update.location {
                    return location
                }
                if update.authorizationDenied {
                    return nil
                }
            }
        } catch {
            print(error)
        }
        return nil
    }
}
