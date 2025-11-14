//
//  ContentView.swift
//  MapKitDemo1003
//
//  Created by Ciro Andrea De Marco on 07/11/25.
//

import CoreLocation
import MapKit
import SwiftUI

struct ContentView: View {
    
    @State private var locationManager = CLLocationManager()
    @State private var isSheetPresented = true
    @State private var searchText = ""
    @State private var camera: MapCameraPosition = .automatic
    
    // Coordinate dei bar
    let bar = CLLocationCoordinate2D(latitude: 40.84798474870608, longitude: 14.287826012114767)
    let rom = CLLocationCoordinate2D(latitude: 40.83749100141047, longitude: 14.305909926464699)
    let ago = CLLocationCoordinate2D(latitude: 40.829113638636684, longitude: 14.314063842162215)
    let brippo = CLLocationCoordinate2D(latitude: 40.83158149889181, longitude: 14.312261397639608)
    let mayomayo = CLLocationCoordinate2D(latitude: 40.83902511317639, longitude: 14.300733823239458)
    let myshadom = CLLocationCoordinate2D(latitude: 40.84335548628415, longitude: 14.300647095493883)
    let parapapi = CLLocationCoordinate2D(latitude: 40.82759108288115, longitude: 14.316540671293177)
    let maggio = CLLocationCoordinate2D(latitude: 40.83863105032616, longitude: 14.300919486042751)
    let crystal = CLLocationCoordinate2D(latitude: 40.83932701495079, longitude: 14.300529922110169)
    
    
    
    var body: some View {
        Map(position: $camera) {
            // Annotazioni
            Annotation("Bar Vela", coordinate: bar) {
                Image("BarVela")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .clipShape(Circle())
            }
            Annotation("Bar Antonio", coordinate: crystal) {
                Image("Bar Antonio")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .clipShape(Circle())
            }
            Annotation("Bar Uni", coordinate: rom) {
                Image("BarUni")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .clipShape(Circle())
            }
            Annotation("Bar Sorriso", coordinate: ago) {
                Image("BarSorriso")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .clipShape(Circle())
            }
            Annotation("Bar Alexander", coordinate: brippo) {
                Image("BarAlexander")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .clipShape(Circle())
            }
            Annotation("Bar Swamy", coordinate: mayomayo) {
                Image("BarSwamy")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .clipShape(Circle())
            }
            Annotation("Mariposa", coordinate: myshadom) {
                Image("BarMariposa")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .clipShape(Circle())
            }
            Annotation("Bar Lume", coordinate: parapapi) {
                Image("BarLume")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .clipShape(Circle())
            }
            Annotation("Bar Trotta", coordinate: maggio) {
                Image("BarTrotta")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .clipShape(Circle())
            }
        }
        .mapControls {
            MapCompass()
        }
        .mapStyle(.hybrid)
        .overlay(
            
            Button("Love Position") {
                camera = .region(
                    MKCoordinateRegion(
                        center: bar,
                        latitudinalMeters: 200,
                        longitudinalMeters: 200
                    )
                )
            }
                .padding()
                .background(.thinMaterial)
                .cornerRadius(12)
                .padding(.bottom, 20),
            alignment: .bottom
        )
        
    }
}
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
     }
}


