//
//  TextViewPreview.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 14.02.2025.
//

import SwiftUI

struct TextViewExample: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var firstName: String = ""
    @State private var lastName: String = ""
    @State private var phoneNumber = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 44) {
                VStack(spacing: 20) {
                    PrimaryTextField("Email", text: $email)
                        .materialStyle(icon: "envelope")
                        .keyboardType(.emailAddress)
                        .textContentType(.emailAddress)
                        .autocorrectionDisabled(true)
                        .textInputAutocapitalization(.never)

                    PrimarySecureField("Password", text: $password)
                        .keyboardType(.default)
                        .textContentType(.password)
                        .autocorrectionDisabled(true)
                        .textInputAutocapitalization(.never)
                }
                VStack(spacing: 20) {
                    PrimaryTextField("First Name", text: $firstName)
                        .materialStyle(icon: "pencil.line")
                        .keyboardType(.default)
                        .textContentType(.givenName)
                        .autocorrectionDisabled(true)
                        .textInputAutocapitalization(.words)

                    PrimaryTextField("Last Name", text: $lastName)
                        .materialStyle(icon: "pencil.line")
                        .keyboardType(.default)
                        .textContentType(.familyName)
                        .autocorrectionDisabled(true)
                        .textInputAutocapitalization(.words)
                }
                VStack(spacing: 20) {
                    PrimaryTextField("Phone", text: $phoneNumber, format: .phoneNumber)
                        .materialStyle(icon: "phone")
                        .keyboardType(.phonePad)
                        .textContentType(.telephoneNumber)
                }
            }
        }
        .frame(maxHeight: .infinity)
        .padding()
        .background(Color.gray.opacity(0.1))
    }
}

struct TextView_Preview: PreviewProvider {
    static var previews: some View {
        TextViewExample()
    }
}
