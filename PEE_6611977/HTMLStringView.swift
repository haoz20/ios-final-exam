// HTMLStringView.swift

import SwiftUI
import WebKit

// This is a wrapper to use WKWebView within SwiftUI
struct HTMLStringView: UIViewRepresentable {
    let htmlContent: String

    // Creates the WKWebView
    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }

    // Loads the HTML string when the view updates
    func updateUIView(_ uiView: WKWebView, context: Context) {
        uiView.loadHTMLString(htmlContent, baseURL: nil)
    }
}
