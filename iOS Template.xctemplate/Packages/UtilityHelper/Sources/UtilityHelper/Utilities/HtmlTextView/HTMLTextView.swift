//
//  File.swift
//
//
//  Created by Yusuf Tekin on 21.05.2024.
//

import AppConfiguration
import SwiftUI

public struct HTMLTextView: UIViewRepresentable {
    var htmlContent: String
    public init(htmlContent: String, imgPadding: CGFloat = 72) {
        self.htmlContent = htmlContent.cleaningHTML(imgPadding: imgPadding)
    }

    public func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()

        textView.isSelectable = true
        textView.dataDetectorTypes = [.link]
        textView.delegate = context.coordinator
        textView.isEditable = false
        textView.isScrollEnabled = false
        textView.backgroundColor = .clear
        textView.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        textView.setContentCompressionResistancePriority(.required, for: .vertical)

        return textView
    }

    public func updateUIView(_ uiView: UITextView, context: Context) {
        guard let attributedString = NSMutableAttributedString(html: htmlContent) else { return }
        uiView.attributedText = attributedString
            .with(
                font: .systemFont(ofSize: 0)
            )
            .paragraph
    }

    @available(iOS 16.0, *)
    public func sizeThatFits(_ proposal: ProposedViewSize, uiView: UITextView, context: Context) -> CGSize? {
        let targetSize = CGSize(
            width: proposal.width ?? 0,
            height: CGFloat.greatestFiniteMagnitude
        )
        let fittingSize = uiView.sizeThatFits(targetSize)
        return CGSize(width: targetSize.width, height: fittingSize.height)
    }

    public func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    public class Coordinator: NSObject, UITextViewDelegate {
        public func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
            if interaction == UITextItemInteraction.invokeDefaultAction {
                return !URL.canOpenAsDeeplink()
            }
            return true
        }
    }
}

public struct HTMLView: UIViewRepresentable {
    var htmlContent: String
    public init(htmlContent: String) {
        self.htmlContent = htmlContent
    }

    public func makeUIView(context: Context) -> UITextView {
        let textView = UITextView()

        textView.isEditable = false
        textView.isScrollEnabled = true
        textView.backgroundColor = .clear
        textView.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        textView.setContentCompressionResistancePriority(.required, for: .vertical)

        return textView
    }

    public func updateUIView(_ uiView: UITextView, context: Context) {
        guard let attributedString = NSMutableAttributedString(html: htmlContent) else { return }
        uiView.attributedText = attributedString
            .with(
                font: .systemFont(ofSize: 0)
            )
            .paragraph
    }
}
