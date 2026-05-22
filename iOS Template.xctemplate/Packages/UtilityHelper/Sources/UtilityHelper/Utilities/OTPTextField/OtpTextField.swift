//
//  File.swift
//
//
//  Created by Yusuf Tekin on 14.03.2024.
//

import SwiftUI

public struct OtpTextField: View {
    @Binding private var otpString: String
    @FocusState private var isFocused: Bool

    public init(otpString: Binding<String>) {
        _otpString = otpString
    }

    public var body: some View {
        ZStack {
            TextField(String.empty, text: $otpString)
                .focused($isFocused)
                .onChange(of: otpString) { newValue in
                    if newValue.count > 6 {
                        otpString = String(newValue.prefix(6))
                    }
                }
                .foregroundColor(.clear)
                .frame(height: 56)
                .accentColor(.clear)
                .keyboardType(.numberPad)

            HStack(spacing: 8) {
                ForEach(0 ..< 6) { groupIndex in
                    OtpCodeBox(otpString: $otpString, index: groupIndex)
                }
            }
        }
        .frame(height: 56)
        .onAppear {
            isFocused = true
        }
    }
}

struct OtpCodeBox: View {
    @Binding var otpString: String
    let index: Int

    private var displayText: String {
        otpString.count > index ? String(otpString[index]) : " "
    }

    private var displayColor: Color {
        otpString.count == index ? Color(UIColor.systemBlue) : .clear
    }

    var body: some View {
        ZStack {
            Color.clear
            Text(displayText)
        }
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(displayColor, lineWidth: 1)
        )
        .aspectRatio(40 / 43, contentMode: .fit)
    }
}

extension String {
    var length: Int { count }

    subscript(i: Int) -> String { self[i ..< i + 1] }

    func substring(fromIndex: Int) -> String { self[min(fromIndex, length) ..< length] }

    func substring(toIndex: Int) -> String { self[0 ..< max(0, toIndex)] }

    subscript(r: Range<Int>) -> String {
        let range = Range(uncheckedBounds: (lower: max(0, min(length, r.lowerBound)),
                                            upper: min(length, max(0, r.upperBound))))
        let start = index(startIndex, offsetBy: range.lowerBound)
        let end = index(start, offsetBy: range.upperBound - range.lowerBound)
        return String(self[start ..< end])
    }
}
