//
//  BindedDatePickerView.swift
//  DesignSystem
//
//  Created by Yusuf Tekin on 20.09.2024.
//

import SwiftUI

public struct BindedDatePickerView: View {
    public enum DatePickerType {
        case hourAndMinute
        case date

        var component: DatePicker.Components {
            switch self {
            case .hourAndMinute:
                return [.hourAndMinute]
            case .date:
                return [.date]
            }
        }

        var format: String {
            switch self {
            case .hourAndMinute:
                "HH:mm"
            case .date:
                "dd/MM/yyyy"
            }
        }
    }

    @State private var text: String = ""
    private var placeholder: String? = "Tarih Seç"
    private var minimum: Date?
    private var maximum: Date?
    var state: ValidationState?
    @Binding private var selectedDate: Date?
    @State private var showDatePicker = false
    var type: DatePickerType

    var pickerDate: Binding<Date> {
        Binding {
            if let selectedDate {
                return selectedDate
            } else {
                DispatchQueue.main.async {
                    selectedDate = minimum ?? Date()
                }
                return minimum ?? Date()
            }
        } set: { date in
            DispatchQueue.main.async {
                selectedDate = date
            }
        }
    }

    public init(
        placeholder: String? = nil,
        minimum: Date? = nil,
        maximum: Date? = nil,
        selectedDate: Binding<Date?>,
        state: ValidationState? = nil,
        showDatePicker: Bool = false,
        type: DatePickerType = .date
    ) {
        self.placeholder = placeholder
        self.minimum = minimum
        self.maximum = maximum
        self.state = state
        self.type = type
        _selectedDate = selectedDate
        self.showDatePicker = showDatePicker
        if let selectedDate = selectedDate.wrappedValue {
            text = dateFormatter.string(from: selectedDate)
        }
    }

    private var closedRange: ClosedRange<Date> {
        let minimum = minimum ?? Date.distantPast
        let maximum = maximum ?? Date.distantFuture
        if maximum > minimum {
            return minimum ... maximum
        }
        return maximum.addingTimeInterval(-1) ... maximum
    }

    public var body: some View {
        VStack(alignment: .leading) {
            Button(action: {
                showDatePicker = true
            }, label: {
                HStack {
                    if let selectedDate {
                        Text(dateFormatter.string(from: selectedDate))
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
            "",
            selection: pickerDate,
            in: closedRange,
            displayedComponents: type.component
        )
        .if(type == .date, transform: { content in
            content.datePickerStyle(.graphical)
        })
        .if(type == .hourAndMinute, transform: { content in
            content.datePickerStyle(.wheel)
        })
        .frame(width: 320)
        .datePickerPresentation()
        .onChange(of: pickerDate.wrappedValue) { value in
            didDateSelected(value)
        }
        .onAppear(perform: {
            didDateSelected(pickerDate.wrappedValue)
        })
        .onDisappear(perform: {
            didDateSelected(pickerDate.wrappedValue)
        })
    }

    private func didDateSelected(_ selectedDate: Date) {
        text = dateFormatter.string(from: selectedDate)
    }

    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = type.format
        return formatter
    }

    @ViewBuilder
    func messageText(state: ValidationState) -> some View {
        if let message = state.message {
            HStack(spacing: 8) {
                Image(systemName: state.iconName)
                    .frame(width: 24, height: 24)
                Text(message)
            }
            .foregroundColor(state.color)
        }
    }
}
