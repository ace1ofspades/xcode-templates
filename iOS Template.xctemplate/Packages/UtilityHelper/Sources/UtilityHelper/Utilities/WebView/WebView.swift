//
//  PaymentWebViewPresentable.swift
//  Payment
//
//  Created by Yusuf Tekin on 30.10.2024.
//

import AppConfiguration
import SwiftUI
@preconcurrency import WebKit

public struct WebView: UIViewRepresentable {
    let webView: WKWebView = WKWebView(frame: CGRect.zero, configuration: WKWebViewConfiguration.config)

    let htmlBody: String
    let coordinator: Coordinator

    public init(htmlBody: String, coordinator: WebView.Coordinator) {
        self.htmlBody = htmlBody
        self.coordinator = coordinator
    }

    public func makeUIView(context: Context) -> WKWebView {
        webView.scrollView.isScrollEnabled = true
        webView.scrollView.bounces = false
        webView.allowsBackForwardNavigationGestures = false
        webView.contentMode = .scaleToFill

        webView.scrollView.delegate = context.coordinator

        webView.navigationDelegate = context.coordinator
        webView.loadHTMLString(htmlBody, baseURL: nil)
        return webView
    }

    public func updateUIView(_ uiView: WKWebView, context: Context) {
    }

    public func makeCoordinator() -> Coordinator { coordinator }
}
