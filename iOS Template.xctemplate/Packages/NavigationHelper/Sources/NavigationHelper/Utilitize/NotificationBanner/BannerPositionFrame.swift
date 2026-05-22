//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-03-15.
//

import Foundation
import UIKit

public enum BannerPosition: Int {
    case bottom
    case top
}

class BannerPositionFrame {
    private(set) var startFrame: CGRect!
    private(set) var endFrame: CGRect!

    init(
        bannerPosition: BannerPosition,
        bannerWidth: CGFloat,
        bannerHeight: CGFloat,
        maxY: CGFloat,
        finishYOffset: CGFloat = 0,
        edgeInsets: UIEdgeInsets?
    ) {
        startFrame = startFrame(
            for: bannerPosition,
            bannerWidth: bannerWidth,
            bannerHeight: bannerHeight,
            maxY: maxY,
            edgeInsets: edgeInsets
        )

        endFrame = endFrame(
            for: bannerPosition,
            bannerWidth: bannerWidth,
            bannerHeight: bannerHeight,
            maxY: maxY,
            finishYOffset: finishYOffset,
            edgeInsets: edgeInsets
        )
    }

    /**
        Returns the start frame for the notification banner based on the given banner position
        - parameter bannerPosition: The position the notification banners should slide in from
        - parameter bannerWidth: The width of the notification banner
        - parameter bannerHeight: The height of the notification banner
        - parameter maxY: The maximum `y` position the banner can slide in from. This value is only used
        if the bannerPosition is .bottom
        - parameter edgeInsets: The sides edges insets from superview
     */
    private func startFrame(
        for bannerPosition: BannerPosition,
        bannerWidth: CGFloat,
        bannerHeight: CGFloat,
        maxY: CGFloat,
        edgeInsets: UIEdgeInsets?
    ) -> CGRect {
        let edgeInsets = edgeInsets ?? .zero

        switch bannerPosition {
        case .bottom:
            return CGRect(
                x: edgeInsets.left,
                y: maxY,
                width: bannerWidth - edgeInsets.left - edgeInsets.right,
                height: bannerHeight
            )
        case .top:
            return CGRect(
                x: edgeInsets.left,
                y: -bannerHeight,
                width: bannerWidth - edgeInsets.left - edgeInsets.right,
                height: bannerHeight
            )
        }
    }

    /**
     Returns the end frame for the notification banner based on the given banner position
     - parameter bannerPosition: The position the notification banners should slide in from
     - parameter bannerWidth: The width of the notification banner
     - parameter bannerHeight: The height of the notification banner
     - parameter maxY: The maximum `y` position the banner can slide in from. This value is only used if the bannerPosition is .bottom
     - parameter finishYOffset: The `y` position offset the banner can slide in. Used for displaying several banenrs simaltaneously
     - parameter edgeInsets: The sides edges insets from superview
     */
    private func endFrame(
        for bannerPosition: BannerPosition,
        bannerWidth: CGFloat,
        bannerHeight: CGFloat,
        maxY: CGFloat,
        finishYOffset: CGFloat = 0,
        edgeInsets: UIEdgeInsets?
    ) -> CGRect {
        let edgeInsets = edgeInsets ?? .zero

        switch bannerPosition {
        case .bottom:
            return CGRect(
                x: edgeInsets.left,
                y: maxY - bannerHeight - edgeInsets.bottom - finishYOffset,
                width: startFrame.width,
                height: startFrame.height)
        case .top:
            return CGRect(
                x: edgeInsets.left,
                y: edgeInsets.top + finishYOffset,
                width: startFrame.width,
                height: startFrame.height
            )
        }
    }
}
