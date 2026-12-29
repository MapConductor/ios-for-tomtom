import CoreLocation
@_spi(MapConductorDriver) import MapConductorCore
import TomTomSDKMapDisplay
import UIKit

/// Renders MapConductor markers as native TomTom `Marker`s.
///
/// TomTom's `Marker` exposes mutable `coordinate`, `image` and `isVisible`, so position/visibility/
/// icon changes update the existing instance in place (no remove + re-create). This is important:
/// re-creating a marker on every drag frame floods the main thread and freezes the app (mirrors the
/// Android fix).
@MainActor
final class TomTomMarkerRenderer: AbstractMarkerOverlayRenderer<TomTomActualMarker> {
    weak var map: TomTomMap?

    init(map: TomTomMap?) {
        self.map = map
        super.init()
    }

    override func onAdd(data: [MarkerOverlayAddParams]) async -> [TomTomActualMarker?] {
        guard let map else { return data.map { _ in nil } }
        return data.map { params in
            var options = MarkerOptions(
                coordinate: params.state.position.toCoordinate(),
                pinImage: params.bitmapIcon.bitmap,
                tag: params.state.id
            )
            options.placementAnchor = params.bitmapIcon.anchor
            let marker = try? map.addMarker(options: options)
            marker?.isVisible = params.state.getAnimation() == nil
            return marker
        }
    }

    override func onChange(data: [MarkerOverlayChangeParams<TomTomActualMarker>]) async -> [TomTomActualMarker?] {
        data.map { params in
            guard let marker = params.prev.marker else { return nil }
            // Write only what changed. A Marker whose coordinate is written while it is hidden
            // (its animation playing on the overlay, or the state not visible) stays hidden
            // after `isVisible` turns true again, so a hidden Marker gets its coordinate once
            // it is visible: below, or in setMarkerVisible when its animation ends.
            if params.current.fingerPrint.icon != params.prev.fingerPrint.icon {
                marker.image = params.bitmapIcon.bitmap
                marker.placementAnchor = params.bitmapIcon.anchor
            }
            if params.current.state.getAnimation() == nil {
                marker.isVisible = params.current.visible
            }
            if marker.isVisible { Self.place(marker, at: params.current.state) }
            return marker
        }
    }

    override func onRemove(data: [MarkerEntity<TomTomActualMarker>]) async {
        for entity in data {
            if let marker = entity.marker {
                map?.remove(annotation: marker)
            }
        }
    }

    /// onChange updates the Marker in place, so the entity's is the one on the map.
    /// The coordinate is written after the Marker is visible again (see onChange).
    override func setMarkerVisible(_ entity: MarkerEntity<TomTomActualMarker>, visible: Bool) {
        guard let marker = entity.marker else { return }
        marker.isVisible = visible
        if visible { Self.place(marker, at: entity.state) }
    }

    /// Moves `marker` to where `state` is, writing the coordinate only when it differs.
    private static func place(_ marker: TomTomActualMarker, at state: MarkerState) {
        let coordinate = state.position.toCoordinate()
        if marker.coordinate.latitude != coordinate.latitude || marker.coordinate.longitude != coordinate.longitude {
            marker.coordinate = coordinate
        }
    }

    override func onPostProcess() async {
        // No-op: TomTom markers are updated directly in place.
    }

    /// Reposition a marker's native coordinate directly (used by the custom drag gesture).
    func moveMarker(_ marker: TomTomActualMarker, to coordinate: CLLocationCoordinate2D) {
        marker.coordinate = coordinate
    }

    override func unbind() {
        map = nil
    }
}
