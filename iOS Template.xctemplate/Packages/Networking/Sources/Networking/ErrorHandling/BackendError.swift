//
//  PresentableError.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Foundation
import Localization

public class PresentableError: Error {
    public private(set) var title: String?
    public private(set) var message: String
    public private(set) var code: Int

    public convenience init() {
        self.init(title: nil, message: Localization.Error.unexpectedError, code: -1)
    }

    public init(title: String? = nil, message: String?, code: Int? = -1) {
        self.title = title
        self.message = message ?? Localization.Error.unexpectedError
        self.code = code ?? -1
    }
}
