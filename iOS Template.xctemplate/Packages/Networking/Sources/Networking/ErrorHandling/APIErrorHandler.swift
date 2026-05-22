//
//  APIErrorHandler.swift
//  Momentup
//
//  Created by Yusuf Tekin on 15.01.2025.
//  Copyright © 2025 Momentup. All rights reserved.
//

import Alamofire
import Foundation
import Localization

public class APIErrorHandler {
    func handleError(data: Data?, statusCode: Int?, failure: AFError? = nil) -> PresentableError {
        if case let .requestRetryFailed(_, originalError) = failure,
           case let .requestRetryFailed(_, originalError) = originalError.asAFError,
           case let .sessionTaskFailed(error as URLError) = originalError.asAFError,
           error.code == .timedOut {
            return PresentableError(message: Localization.Error.timeOut, code: statusCode)
        }
        guard let data else {
            return PresentableError(message: Localization.Error.unexpectedError, code: statusCode)
        }

        do {
            let apiError = try JSONDecoder().decode(APIError.self, from: data)
            let error = apiError.error
            return PresentableError(title: error.errorTitle, message: error.errorMessage, code: statusCode)
        } catch {
            return PresentableError(message: Localization.Error.unexpectedError, code: statusCode)
        }
    }
}
