//
//  File.swift
//
//
//  Created by Yusuf Tekin on 26.02.2024.
//

import SwiftUI
import UtilityHelper

public struct PickerOption<T: Hashable>: Identifiable {
    public var id: String = UUID().uuidString
    public var value: T?
    public var title: String

    public init(value: T? = nil, title: String) {
        self.value = value
        self.title = title
    }
}

public struct PickerView<T: Hashable>: View {
    private var option: Binding<T?>
    var placeholder: String?
    var placeholderColor: Color
    var textColor: Color
    var options: [PickerOption<T>]
    var state: ValidationState?
    var onChange: ((_ selected: PickerOption<T>) -> Void)?

    public init(placeholder: String? = nil, placeholderColor: Color = Color.Default.base, textColor: Color = Color.Layout.foreground, options: [PickerOption<T>] = [], selectedOption: Binding<T?>, state: ValidationState? = nil, onChange: ((_: PickerOption<T>) -> Void)? = nil) {
        self.placeholder = placeholder
        self.placeholderColor = placeholderColor
        self.textColor = textColor
        self.options = options
        self.state = state
        self.onChange = onChange
        option = selectedOption
    }

    public var body: some View {
        PickerBinded(
            placeholder: placeholder,
            placeholderColor: placeholderColor,
            textColor: textColor,
            options: options,
            selectedOption: option,
            state: state,
            onChange: onChange
        )
    }

    struct PickerBinded: View {
        @Binding private var selectedOption: T?
        var placeholder: String?
        var placeholderColor: Color
        var textColor: Color
        var options: [PickerOption<T>]
        var state: ValidationState?
        var onChange: ((_ selected: PickerOption<T>) -> Void)?

        public init(
            placeholder: String? = nil,
            placeholderColor: Color = Color.Default.base,
            textColor: Color = Color.black,
            options: [PickerOption<T>] = [],
            selectedOption: Binding<T?>,
            state: ValidationState? = nil,
            onChange: ((_: PickerOption<T>) -> Void)? = nil
        ) {
            _selectedOption = selectedOption
            self.placeholder = placeholder
            self.placeholderColor = placeholderColor
            self.textColor = textColor
            self.options = options
            self.state = state
            self.onChange = onChange
        }

        private var borderColor: Color {
            state?.onError == true ? .error : .Default.light
        }

        public var body: some View {
            VStack(alignment: .leading) {
                Menu {
                    Picker("Options", selection: $selectedOption) {
                        ForEach(options) { item in
                            Text(item.title).tag(item.value)
                        }
                    }
                    .onChange(of: selectedOption) { index in
                        guard let option = options.first(where: {$0.value == index}) else {return}
                        self.onChange?(option)
                    }
                } label: {
                    HStack {
                        if selectedOption != nil {
                            Text(options.first(where: {$0.value == selectedOption})?.title ?? "")
                                .foregroundColor(textColor)
                        } else {
                            Text(placeholder ?? "")
                                .foregroundColor(placeholderColor)
                        }
                        Spacer()
                      Image(asset: .expandMore)
                            .renderingMode(.template)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 16, height: 16)
                            .tint(Color.Default.base)
                    }
                    .padding()
                    .frame(height: 44.0)
                }
                .overlay(content: {
                    RoundedRectangle(cornerRadius: 4).stroke(borderColor, lineWidth: 1)
                })
                if let state = state {
                    messageText(state: state)
                }
            }
            .buttonStyle(.plain)
        }

        @ViewBuilder
        func messageText(state: ValidationState) -> some View {
            if let message = state.message {
                HStack(spacing: 8) {
                    Image(systemName: state.iconName)
                        .foregroundColor(state.color)
                        .frame(width: 24, height: 24)
                    Text(message)
                        .foregroundColor(state.color)
                }
            }
        }
    }
}

public extension PickerView {
    init(
        placeholder: String? = nil,
        placeholderColor: Color = Color.Default.base,
        textColor: Color = Color.black,
        options: [PickerOption<T>] = [],
        selectedOption: Int? = nil,
        state: ValidationState? = nil,
        onChange: ((_: PickerOption<T>) -> Void)? = nil
    ) where T == Int {
        self.init(
            placeholder: placeholder,
            placeholderColor: placeholderColor,
            textColor: textColor,
            options: options,
            selectedOption: State(initialValue: selectedOption).projectedValue,
            state: state,
            onChange: onChange
        )
    }
}
