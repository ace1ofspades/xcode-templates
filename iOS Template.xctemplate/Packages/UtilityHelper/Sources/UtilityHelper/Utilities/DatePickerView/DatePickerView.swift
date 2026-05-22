//
//  File.swift
//
//
//  Created by Yusuf Tekin on 26.02.2024.
//

import Localization
import SwiftUI

public struct DatePickerView: View {
    @State private var text: String = String.empty
    private var placeholder: String? = Localization.choose
    private var minimum: Date?
    private var maximum: Date?
    var state: ValidationState?
    @State private var selectedDate = Date()
    @State private var showDatePicker = false
    var action: ((_ selectedDate: Date) -> Void)?

    public init(placeholder: String? = nil, minimum: Date? = nil, maximum: Date? = nil, selectedDate: Date? = nil, state: ValidationState? = nil, showDatePicker: Bool = false, action: ((_: Date) -> Void)? = nil) {
        self.placeholder = placeholder
        self.minimum = minimum
        self.maximum = maximum
        self.state = state
        _selectedDate = State(initialValue: selectedDate ?? Date())
        self.action = action
        self.showDatePicker = showDatePicker
        if let selectedDate {
            text = dateFormatter.string(from: selectedDate)
        }
    }

    public var body: some View {
        VStack(alignment: .leading) {
            Button(action: {
                showDatePicker = true
            }, label: {
                HStack {
                    if !text.isEmpty {
                        Text(text)
                    } else {
                        Text(placeholder.orEmpty)
                    }
                    Spacer()
                }.padding(EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16))
                    .frame(height: 44.0)
                    .frame(maxWidth: .infinity)
                    .overlay(content: {
                        RoundedRectangle(cornerRadius: 4).stroke(Color.gray, lineWidth: 1)
                    })
            })
            if let state = state {
                messageText(state: state)
            }
        }
        .autoEdgePopover(isPresented: $showDatePicker) {
            datePicker
        }
    }

    var datePicker: some View {
        DatePicker(
            String.empty,
            selection: $selectedDate,
            in: (minimum ?? Date.distantPast) ... (maximum ?? Date.distantFuture),
            displayedComponents: [.date]
        )
        .datePickerStyle(.graphical)
        .frame(width: 350)
        .datePickerPresentation()
        .onChange(of: selectedDate) { value in
            didDateSelected(value)
        }
        .onAppear(perform: {
            didDateSelected(selectedDate)
        })
        .onDisappear(perform: {
            didDateSelected(selectedDate)
        })
    }

    private func didDateSelected(_ selectedDate: Date) {
        text = dateFormatter.string(from: selectedDate)
        action?(selectedDate)
    }

    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"
        return formatter
    }

    @ViewBuilder
    func messageText(state: ValidationState) -> some View {
        if let message = state.message {
            HStack(spacing: 8) {
                Image(systemName: state.iconName)
                    .foregroundColor(state.color)
                    .frame(width: 24, height: 24)
                Text(message)
            }
            .foregroundColor(state.color)
        }
    }
}
