//
//  File.swift
//
//
//  Created by Eren Bayrak on 2024-03-15.
//

import SnapKit
import UIKit

open class NotificationBanner: BaseNotificationBanner {
    public init(customView: UIView) {
        super.init()
        self.customView = customView

        contentView.addSubview(customView)
        customView.snp.makeConstraints { make in
            make.edges.equalTo(contentView)
        }

        spacerView.backgroundColor = customView.backgroundColor
    }

    public required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
