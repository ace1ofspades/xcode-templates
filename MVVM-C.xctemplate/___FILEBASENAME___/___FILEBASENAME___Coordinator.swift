//___FILEHEADER___

import NavigationHelper
import SwiftUI

// MARK: - ___VARIABLE_productName:identifier___Coordinator

class ___VARIABLE_productName:identifier___Coordinator: Coordinator {
    var navigationController: UINavigationController

    init(
        _ navigationController: UINavigationController
    ) {
        self.navigationController = navigationController
    }

    /// Open ___VARIABLE_productName:identifier___View with Default___VARIABLE_productName:identifier___ViewModel
    func start() {
        let viewModel = Default___VARIABLE_productName:identifier___ViewModel(coordinator: self)
        let view = ___VARIABLE_productName:identifier___View(viewModel: viewModel)
        let controller = BaseHostingController(rootView: view)

        navigationController.present(controller, animated: true)
    }
}