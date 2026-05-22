//
//  ButtonStyleProtocol.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 30.01.2025.
//

import SwiftUI
import UtilityHelper

public protocol ButtonStyleProtocol: ButtonStyle {
    var isLoading: Bool { get }
    var isEnabled: Bool { get }
    var isFilled: Bool { get }

    var padding: EdgeInsets { get }
    var radius: CGFloat { get }
    var lineWidth: CGFloat { get }

    var disabledBackgroundColor: Color { get }
    var disabledForegroundColor: Color { get }
    var disabledStrokeColor: Color { get }

    var loadingBackgroundColor: Color { get }
    var loadingForegroundColor: Color { get }
    var loadingStrokeColor: Color { get }

    var normalBackgroundColor: Color { get set }
    var normalForegroundColor: Color { get set }
    var normalStrokeColor: Color { get }

    var highlightedBackgroundColor: Color { get set }
    var highlightedForegroundColor: Color { get set }
    var highlightedStrokeColor: Color { get }

    func getBackgroundColor(_ isPressed: Bool) -> Color
    func getForegroundColor(_ isPressed: Bool) -> Color
    func getStrokeColor(_ isPressed: Bool) -> Color

    func padding(_ length: CGFloat) -> Self
    func padding(_ edges: Edge.Set, _ length: CGFloat) -> Self
    func padding(_ padding: EdgeInsets) -> Self
    func radius(_ radius: CGFloat) -> Self

    init(padding: EdgeInsets, radius: CGFloat, filled: Bool)
}

extension ButtonStyleProtocol {
    public func getBackgroundColor(_ isPressed: Bool) -> Color {
        guard !isLoading else { return loadingBackgroundColor }
        guard isEnabled else { return disabledBackgroundColor }
        guard !isPressed else { return highlightedBackgroundColor }
        return normalBackgroundColor
    }

    public func getStrokeColor(_ isPressed: Bool) -> Color {
        guard !isLoading else { return loadingStrokeColor }
        guard isEnabled else { return disabledStrokeColor }
        guard !isPressed else { return highlightedStrokeColor }
        return normalStrokeColor
    }

    public func getForegroundColor(_ isPressed: Bool) -> Color {
        guard !isLoading else { return loadingForegroundColor }
        guard isEnabled else { return disabledForegroundColor }
        guard !isPressed else { return highlightedForegroundColor }
        return normalForegroundColor
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration
            .label
            .if(isFilled, transform: { content in
                content.frame(maxWidth: .infinity)
            })
            .padding(padding)
            .backgroundStroke(
                radius,
                strokeColor: getStrokeColor(configuration.isPressed),
                fillColor: getBackgroundColor(configuration.isPressed),
                lineWidth: lineWidth
            )
            .foregroundStyle(getForegroundColor(configuration.isPressed))
            .if(isLoading) { label in
                label.overlay(content: { ProgressView() })
            }
    }
}

// MARK: ButtonStyle full width

extension ButtonStyleProtocol {
    public var filled: Self {
        .init(padding: padding, radius: radius, filled: true)
    }
}

// MARK: ButtonStyle padding

extension ButtonStyleProtocol {
    public func padding(_ length: CGFloat) -> Self { padding(.all, length) }
    public func padding(_ edges: Edge.Set = .all, _ length: CGFloat = 0) -> Self {
        let insets = EdgeInsets(
            top: edges.contains(.top) ? length : 0,
            leading: edges.contains(.leading) ? length : 0,
            bottom: edges.contains(.bottom) ? length : 0,
            trailing: edges.contains(.trailing) ? length : 0
        )
        return padding(insets + padding)
    }

    public func padding(_ padding: EdgeInsets) -> Self { .init(padding: padding, radius: radius, filled: isFilled) }
    public func radius(_ radius: CGFloat) -> Self { .init(padding: padding, radius: radius, filled: isFilled) }
}

// MARK: ButtonStyle text color

extension ButtonStyleProtocol {
    public func textColor(_ color: Color) -> Self {
        var style = self
        style.normalForegroundColor = color
        style.highlightedForegroundColor = color

        return style
    }
}
