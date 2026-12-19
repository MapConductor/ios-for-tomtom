import Combine
import CoreGraphics
import CoreLocation
import Foundation
import MapConductorCore
import Swift
import SwiftUI
import TomTomSDKMapDisplay
import UIKit
import _Concurrency
import _StringProcessing
import _SwiftConcurrencyShims
extension MapConductorFoundation::MapCameraPosition {
  final public func toCameraUpdate() -> TomTomSDKMapDisplay::CameraUpdate
}
extension TomTomSDKMapDisplay::CameraProperties {
  public func toMapCameraPosition(visibleRegion: MapConductorFoundation::VisibleRegion? = nil, logicalTiltHint: Swift::Double? = nil) -> MapConductorFoundation::MapCameraPosition
}
public protocol TomTomMapDesignTypeProtocol : MapConductorFoundation::MapDesignTypeProtocol where Self.Identifier == Swift::String {
}
public typealias TomTomMapDesignType = any MapConductorForTomTom::TomTomMapDesignTypeProtocol
public struct TomTomMapDesign : MapConductorForTomTom::TomTomMapDesignTypeProtocol, Swift::Hashable {
  public let id: Swift::String
  public let attributionRules: [MapConductorFoundation::AttributionRule]
  public init(id: Swift::String, attributionRules: [MapConductorFoundation::AttributionRule] = [])
  public func getValue() -> Swift::String
  public var styleContainer: TomTomSDKMapDisplay::StyleContainer {
    get
  }
  public static let None: MapConductorForTomTom::TomTomMapDesign
  public static let Standard: MapConductorForTomTom::TomTomMapDesign
  public static let Driving: MapConductorForTomTom::TomTomMapDesign
  public static let Satellite: MapConductorForTomTom::TomTomMapDesign
  public static func Create(id: Swift::String) -> MapConductorForTomTom::TomTomMapDesign
  public static func toMapDesignType(id: Swift::String) -> MapConductorForTomTom::TomTomMapDesignType
  public static func == (a: MapConductorForTomTom::TomTomMapDesign, b: MapConductorForTomTom::TomTomMapDesign) -> Swift::Bool
  public typealias Identifier = Swift::String
  public func hash(into hasher: inout Swift::Hasher)
  public var hashValue: Swift::Int {
    get
  }
}
@_Concurrency::MainActor @preconcurrency public struct TomTomMapView : SwiftUICore::View {
  @_Concurrency::MainActor @preconcurrency public init(state: MapConductorForTomTom::TomTomMapViewState, apiKey: Swift::String? = nil, cameraRestriction: MapConductorFoundation::CameraRestriction? = nil, onMapLoaded: MapConductorFoundation::OnMapLoadedHandler<MapConductorForTomTom::TomTomMapViewState>? = nil, onMapClick: MapConductorFoundation::OnMapEventHandler? = nil, onMapLongClick: MapConductorFoundation::OnMapEventHandler? = nil, onCameraMoveStart: MapConductorFoundation::OnCameraMoveHandler? = nil, onCameraMove: MapConductorFoundation::OnCameraMoveHandler? = nil, onCameraMoveEnd: MapConductorFoundation::OnCameraMoveHandler? = nil, sdkInitialize: (() -> Swift::Void)? = nil, style: (any MapConductorFoundation::MapViewStyle)? = nil, onStyleDiagnostics: (([Swift::String]) -> Swift::Void)? = nil, @MapConductorSwiftUI::MapViewContentBuilder content: @escaping () -> MapConductorSwiftUI::MapViewContent = { MapViewContent() })
  @_Concurrency::MainActor @preconcurrency public var body: some SwiftUICore::View {
    get
  }
  public typealias Body = @_opaqueReturnTypeOf("$s018MapConductorForTomD00ddA4ViewV4bodyQrvp", 0) __
}
final public class TomTomMapViewState : MapConductorFoundation::MapViewState<MapConductorForTomTom::TomTomMapDesignType> {
  final public var mapViewHolder: MapConductorForTomTom::TomTomMapViewHolder? {
    get
  }
  override final public var mapDesignType: MapConductorForTomTom::TomTomMapDesignType {
    get
    set
  }
  public init(id: Swift::String, mapDesignType: MapConductorForTomTom::TomTomMapDesignType = TomTomMapDesign.Standard, cameraPosition: MapConductorFoundation::MapCameraPosition = .Default, uiSettings: MapConductorFoundation::MapUISettings = MapUISettings())
  convenience public init(mapDesignType: MapConductorForTomTom::TomTomMapDesignType = TomTomMapDesign.Standard, cameraPosition: MapConductorFoundation::MapCameraPosition = .Default, uiSettings: MapConductorFoundation::MapUISettings = MapUISettings())
  override final public func getMapViewHolder() -> MapConductorFoundation::AnyMapViewHolder?
  @objc deinit
}
public typealias TomTomActualMarker = TomTomSDKMapDisplay::Marker
public typealias TomTomActualPolyline = TomTomSDKMapDisplay::Line
public typealias TomTomActualPolygon = TomTomSDKMapDisplay::Polygon
public typealias TomTomActualGroundImage = TomTomSDKMapDisplay::Polygon
public typealias TomTomActualCircle = TomTomSDKMapDisplay::Polygon
final public class TomTomZoomAltitudeConverter : MapConductorFoundation::GroundScaleZoomAltitudeConverter {
  public static let tomtomToGoogleZoomBaseOffset: Swift::Double
  public init(zoom0Altitude: Swift::Double = AbstractZoomAltitudeConverter.defaultZoom0Altitude)
  public static func zoomOffset(at latitude: Swift::Double) -> Swift::Double
  public static func tomtomZoomToGoogleZoom(_ tomtomZoom: Swift::Double, latitude: Swift::Double = 0.0) -> Swift::Double
  public static func googleZoomToTomTomZoom(_ googleZoom: Swift::Double, latitude: Swift::Double = 0.0) -> Swift::Double
  @objc deinit
}
@_hasMissingDesignatedInitializers final public class TomTomMapViewHolder : MapConductorFoundation::MapViewHolderProtocol {
  final public let mapView: TomTomSDKMapDisplay::MapView
  final public let map: TomTomSDKMapDisplay::TomTomMap
  final public func toScreenOffset(position: any MapConductorFoundation::GeoPointProtocol) -> CoreFoundation::CGPoint?
  final public func fromScreenOffsetSync(offset: CoreFoundation::CGPoint) -> MapConductorFoundation::GeoPoint?
  public typealias ActualMap = TomTomSDKMapDisplay::TomTomMap
  public typealias ActualMapView = TomTomSDKMapDisplay::MapView
  @objc deinit
}
extension MapConductorForTomTom::TomTomMapView : Swift::Sendable {}
