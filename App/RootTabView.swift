//
//  RootTabView.swift
//  Chopnow
//
//  Created by Rose Visuals on 19/08/2026.
//
import SwiftUI

struct RootTabView: View {

    var body: some View {

        TabView {

            NavigationStack {

                DiscoverView()
            }
            .tabItem {

                Label(
                    "Discover",
                    systemImage: "sparkles"
                )
            }


            NavigationStack {

                Text("Orders")
                    .navigationTitle("Orders")
            }
            .tabItem {

                Label(
                    "Orders",
                    systemImage: "bag"
                )
            }


            NavigationStack {

                Text("Profile")
                    .navigationTitle("Profile")
            }
            .tabItem {

                Label(
                    "Profile",
                    systemImage: "person"
                )
            }
        }
        .tint(ChopnowColors.primaryOrange)
    }
}


#Preview {

    RootTabView()
}
