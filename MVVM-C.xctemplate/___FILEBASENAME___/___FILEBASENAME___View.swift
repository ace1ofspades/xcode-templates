//
//  ___FILEHEADER___
//

import DesignSystem
import Localization
import SwiftUI
import UtilityHelper

// MARK: - ___VARIABLE_productName:identifier___View

struct ___VARIABLE_productName:identifier___View<ViewModel: ___VARIABLE_productName:identifier___ViewModel>: View {
    @ObservedObject var viewModel: ViewModel

    var body: some View {
        ZStack {
            GeometryReader { _ in
                content
            }
            .ignoresSafeArea(.keyboard, edges: .top)
            Loader()
        }
        .dynamicTypeSize(DynamicTypeSize.xSmall ... DynamicTypeSize.xLarge)
        .isLoading(viewModel.isLoading)
        .background(Color.Layout.background)
        .onAppear {
            viewModel.viewDidAppear()
        }
        .onDisappear {
            viewModel.viewDidDisappear()
        }
    }
}

extension ___VARIABLE_productName:identifier___View {
    var content: some View {
        VStack {
            ScrollView {
                Text("___VARIABLE_productName:identifier___View")
            }
            Button(
                "Submit", 
                action: viewModel.onSubmitTap
            )
            .buttonStyle(.primary.filled)
        }
    }
}
