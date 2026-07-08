//
//  ContentView.swift
//  BrownField
//
//  Created by 김동현 on 7/9/26.
//

import SwiftUI

struct ContentView: View {
    @State private var isPresented = false

    var body: some View {
        Button("Open React Native") {
            isPresented = true
        }
        .sheet(isPresented: $isPresented) {
            ReactNativeScreen()
        }
    }
}
#Preview {
    ContentView()
}
