//
//  ContentView.swift
//  TestApp
//
//  Created by Kai Lee on 11/10/25.
//

import SwiftUI
import TestSPM

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .task {
//            InternalStruct()
            PackageStruct()
            PublicStruct()
        }
    }
}

#Preview {
    ContentView()
}
