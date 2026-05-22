//
//  PaymentWebViewPresentable+Coordinator.swift
//  Payment
//
//  Created by Yusuf Tekin on 30.10.2024.
//

import SwiftUI
@preconcurrency import WebKit

public typealias WebViewDecideForPolicy = (_ webView: WKWebView, _ navigationAction: WKNavigationAction, _ decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) -> Void

public extension WebView {
    class Coordinator: NSObject, WKNavigationDelegate, WKUIDelegate, UIScrollViewDelegate {
        let decidePolicy: WebViewDecideForPolicy

        public init(decidePolicy: @escaping WebViewDecideForPolicy) {
            self.decidePolicy = decidePolicy
        }

        public func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            decidePolicy(webView, navigationAction, decisionHandler)
        }

        func webView(webView: WKWebView, didFailLoadWithError error: NSError) {
            print(error.localizedDescription)
        }

        func viewForZoomingInScrollView(scrollView: UIScrollView) -> UIView? {
            return nil
        }
    }
}
