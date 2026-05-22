// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

@propertyWrapper
fileprivate struct Localized {
    var key: String
    var defaultValue: String? = nil

    var wrappedValue: String {
        return key.localized(defaultValue: defaultValue)
    }
}

// MARK: Usage

/*
 let cancelText = Localization.cancel
 */

public enum Localization {
    public static func error(key: String, defaultValue: String) -> String {
        @Localized(key: key, defaultValue: defaultValue) var result
        return result
    }

    @Localized(key: "/Common/Cancel") public static var cancel
    @Localized(key: "/Common/Ok") public static var ok
    @Localized(key: "/Common/Choose") public static var choose
    @Localized(key: "/Common/Edit") public static var edit
    @Localized(key: "/Common/Continue") public static var continueText
    @Localized(key: "/Common/Leave") public static var leave
    @Localized(key: "/Common/Close") public static var close
    @Localized(key: "/Common/Search") public static var search
    @Localized(key: "/Common/Password") public static var password
    @Localized(key: "/Common/Email") public static var email
    @Localized(key: "/Common/LastName") public static var lastName
    @Localized(key: "/Common/FirstName") public static var firstName
    @Localized(key: "/Common/Guest") public static var guest
    @Localized(key: "/Common/Update") public static var update
    @Localized(key: "/Common/TryAgain") public static var tryAgain
    @Localized(key: "/Common/Send") public static var send
    @Localized(key: "/Common/Save") public static var save
    @Localized(key: "/Common/From") public static var from

    public enum Error {
        @Localized(key: "/Error/Error") public static var error
        @Localized(key: "/Error/UserNotFound") public static var userNotFound
        @Localized(key: "/Error/UnknownError") public static var unknownError
        @Localized(key: "/Error/UnexpectedError") public static var unexpectedError
        @Localized(key: "/Error/TimeOut") public static var timeOut

        @Localized(key: "/Error/MediaFileValidationError") public static var mediaFileValidationError
        @Localized(key: "/Error/VideoDurationValidationError") public static var videoDurationValidationError

        @Localized(key: "/Error/NoPersonalInfoError") public static var noPersonalInfoError
        @Localized(key: "/Error/NoSequentialNumbersError") public static var noSequentialNumbersError

        @Localized(key: "/Error/MatchingPasswordsErrorMessage") public static var matchingPasswordsErrorMessage

        @Localized(key: "/Error/InvalidCardName") public static var invalidCardName
        @Localized(key: "/Error/InvalidCardNumber") public static var invalidCardNumber
        @Localized(key: "/Error/InvalidExpireDate") public static var invalidExpireDate
        @Localized(key: "/Error/InvalidSecurityCode") public static var invalidSecurityCode
    }

    public enum Date {
        @Localized(key: "/Date/FormatYear") public static var formatYear
        @Localized(key: "/Date/FormatMonth") public static var formatMonth
        @Localized(key: "/Date/FormatWeek") public static var formatWeek
        @Localized(key: "/Date/FormatDay") public static var formatDay
        @Localized(key: "/Date/FormatHour") public static var formatHour
        @Localized(key: "/Date/FormatMinute") public static var formatMinute
        @Localized(key: "/Date/FormatSecond") public static var formatSecond
        @Localized(key: "/Date/MemberForYear") public static var memberForYear
        @Localized(key: "/Date/MemberForMonth") public static var memberForMonth
        @Localized(key: "/Date/NewMember") public static var newMember
        @Localized(key: "/Date/FormatSecondShort") public static var formatSecondShort
    }

    public enum SharedDomain {
        @Localized(key: "/SharedDomain/AgreementType/PrivacyPolicy") public static var privacyPolicy
        @Localized(key: "/SharedDomain/AgreementType/TermsOfUse") public static var termsOfUse
        @Localized(key: "/SharedDomain/AgreementType/TermsAndConditions") public static var termsAndConditions
        @Localized(key: "/SharedDomain/AgreementType/CookiePolicy") public static var cookiePolicy
        @Localized(key: "/SharedDomain/AgreementType/UserAgreement") public static var userAgreement
        @Localized(key: "/SharedDomain/AgreementType/ContentPolicy") public static var contentPolicy
        @Localized(key: "/SharedDomain/AgreementType/DistanceSalesContract") public static var distanceSalesContract
    }

    public enum TabItems {
        @Localized(key: "/TabItems/Home") public static var home
        @Localized(key: "/TabItems/Profile") public static var profile
    }

    public enum Home {
        @Localized(key: "/Home/HeaderMessage") public static var headerMessage
    }

    public enum RegisterView {
        @Localized(key: "/RegisterView/Title") public static var title
        @Localized(key: "/RegisterView/Description") public static var description
        @Localized(key: "/RegisterView/OrUsing") public static var orUsing
        @Localized(key: "/RegisterView/AgreementDescription") public static var agreementDescription
        @Localized(key: "/RegisterView/RetypePassword") public static var retypePassword
    }

    public enum LoginView {
        @Localized(key: "/LoginView/Title") public static var title
        @Localized(key: "/LoginView/Description") public static var description
        @Localized(key: "/LoginView/ForgotPassword") public static var forgotPassword
        @Localized(key: "/LoginView/Login") public static var login
        @Localized(key: "/LoginView/OrUsing") public static var orUsing
        @Localized(key: "/LoginView/DontHaveAnAccount") public static var dontHaveAnAccount
        @Localized(key: "/LoginView/SignUp") public static var signUp
        @Localized(key: "/LoginView/Skip") public static var skip
    }

    public enum OnboardingView {
        @Localized(key: "/OnboardingView/Finish") public static var finish
        @Localized(key: "/OnboardingView/Next") public static var next
        @Localized(key: "/OnboardingView/Skip") public static var skip
    }

    public enum AppSplash {
        @Localized(key: "/AppSplash/pleaseUpdate") public static var pleaseUpdate
        @Localized(key: "/AppSplash/pleaseUpdateDesctiption") public static var pleaseUpdateDesctiption
        @Localized(key: "/AppSplash/couldNotConnect") public static var couldNotConnect
        @Localized(key: "/AppSplash/couldNotConnectDescription") public static var couldNotConnectDescription
    }

    public enum Profile {
        @Localized(key: "/Profile/Title") public static var title
        @Localized(key: "/Profile/Language") public static var language
    }

    public enum ActivateCode {
        @Localized(key: "/ActivateCode/pageTitle") public static var pageTitle
        @Localized(key: "/ActivateCode/pageSecondTitle") public static var pageSecondTitle
        @Localized(key: "/ActivateCode/mailDescription") public static var mailDescription
        @Localized(key: "/ActivateCode/checkSpam") public static var checkSpam
        @Localized(key: "/ActivateCode/resendCode") public static var resendCode
    }

    public enum CreateNewPassword {
        @Localized(key: "/CreateNewPassword/pageTitle") public static var pageTitle
        @Localized(key: "/CreateNewPassword/pageSecondTitle") public static var pageSecondTitle
        @Localized(key: "/CreateNewPassword/newPasswordPlaceholder") public static var newPasswordPlaceholder
    }

    public enum ForgetPassword {
        @Localized(key: "/ForgetPassword/pageTitle") public static var pageTitle
        @Localized(key: "/ForgetPassword/pageSecondTitle") public static var pageSecondTitle
    }

    public enum LanguageView {
        @Localized(key: "/LanguageView/pageTitle") public static var pageTitle
    }
}

extension String {
    func localized(defaultValue: String? = nil) -> String {
        if let languageBundle = Bundle.languageBundle {
            return NSLocalizedString(
                self,
                tableName: nil,
                bundle: languageBundle,
                value: defaultValue ?? "",
                comment: ""
            )
        }
        return NSLocalizedString(
            self,
            bundle: .module,
            value: defaultValue ?? "",
            comment: ""
        )
    }
}
