import SwiftUI
import MapKit

/// Represents a map pin annotation with coordinate and title.
struct PinAnnotation {
    let latitude: CLLocationDegrees
    let longitude: CLLocationDegrees
    let title: String
}

/// A SwiftUI wrapper around MKMapView to display map pins and handle user interaction.
struct MapView: UIViewRepresentable {
    /// Default latitude for map center if no pins are provided.
    let defaultLatitude: CLLocationDegrees
    /// Default longitude for map center if no pins are provided.
    let defaultLongitude: CLLocationDegrees
    /// Default location name (used as a fallback).
    let defaultLocationName: String
    /// Vertical offset to adjust map centering.
    var verticalOffset: CLLocationDegrees = 0.0
    /// Optional closure called when user interacts with the map.
    var onMapInteraction: (() -> Void)? = nil
    /// Binding to an array of pins to display on the map.
    @Binding var pins: [PinAnnotation]

    /// Creates a MapView instance.
    /// - Parameters:
    ///   - latitude: Initial latitude for the map.
    ///   - longitude: Initial longitude for the map.
    ///   - locationName: Default location name.
    ///   - verticalOffset: Optional vertical offset for map centering.
    ///   - onMapInteraction: Closure triggered on map interaction.
    ///   - pins: Binding to pins to display.
    init(latitude: Double, longitude: Double, locationName: String, verticalOffset: CLLocationDegrees? = 0.0, onMapInteraction: (() -> Void)? = nil, pins: Binding<[PinAnnotation]>) {
        self.defaultLatitude = latitude
        self.defaultLongitude = longitude
        self.defaultLocationName = locationName
        self.verticalOffset = verticalOffset!
        self.onMapInteraction = onMapInteraction
        self._pins = pins
    }
    
    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.delegate = context.coordinator

        // Add tap recognizer to detect taps and collapse sheets if needed
        let tap = UITapGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.userTapped))
        tap.cancelsTouchesInView = false
        mapView.addGestureRecognizer(tap)

        return mapView
    }

    func updateUIView(_ uiView: MKMapView, context: Context) {
        // Remove existing annotations
        uiView.removeAnnotations(uiView.annotations)
            
        // Add annotations for all pins
        for pin in pins {
            let annotation = MKPointAnnotation()
            annotation.coordinate = CLLocationCoordinate2D(latitude: pin.latitude, longitude: pin.longitude)
            annotation.title = pin.title
            uiView.addAnnotation(annotation)
        }
        
        // Center map around first pin, or fallback to default location
        if let firstPin = pins.first {
            let center = CLLocationCoordinate2D(latitude: firstPin.latitude - verticalOffset,
                                                longitude: firstPin.longitude)
            let region = MKCoordinateRegion(center: center,
                                            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05))
            
            // Only set the region once on initial load
            if context.coordinator.lastSetRegion == nil {
                uiView.setRegion(region, animated: false)
                context.coordinator.lastSetRegion = region
            }
        } else {
            let center = CLLocationCoordinate2D(latitude: defaultLatitude - verticalOffset,
                                                longitude: defaultLongitude)
            let region = MKCoordinateRegion(center: center,
                                            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05))
            if context.coordinator.lastSetRegion == nil {
                uiView.setRegion(region, animated: false)
                context.coordinator.lastSetRegion = region
            }
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    /// Coordinator to manage MKMapView delegate methods and user interactions.
    class Coordinator: NSObject, MKMapViewDelegate {
        var parent: MapView
        private var lastInteractionTime = Date.distantPast
        var lastSetRegion: MKCoordinateRegion? = nil
        private var hasInitialRegionSet = false

        init(_ parent: MapView) {
            self.parent = parent
        }

        /// Called when user taps on the map.
        @objc func userTapped() {
            triggerCollapse()
        }

        func mapView(_ mapView: MKMapView, regionWillChangeAnimated animated: Bool) {
            // Ignore first region change as it is initial setup
            if !hasInitialRegionSet {
                hasInitialRegionSet = true
                return
            }
            triggerCollapse()
        }

        func mapView(_ mapView: MKMapView, regionDidChangeAnimated animated: Bool) {
            // Remember current map region to prevent unwanted resets
            lastSetRegion = mapView.region
        }

        /// Trigger the collapse action throttled to avoid frequent calls.
        private func triggerCollapse() {
            let now = Date()
            if now.timeIntervalSince(lastInteractionTime) > 0.6 {
                lastInteractionTime = now
                parent.onMapInteraction?()
            }
        }
    }
}

struct MapView_Preview: View {
    @State var pins: [PinAnnotation] = [PinAnnotation(latitude: -38.2690013478434, longitude: 144.517700043829, title: "Pinned location")]
    
    var body: some View {
        MapView(latitude: -38.2690013478434, longitude: 144.517700043829, locationName: "Pinned location", onMapInteraction: {}, pins: $pins)
    }
}

#Preview {
    MapView_Preview()
}
