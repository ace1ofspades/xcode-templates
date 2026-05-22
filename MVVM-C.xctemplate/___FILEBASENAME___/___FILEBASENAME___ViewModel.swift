//___FILEHEADER___

import Combine
import Networking
import SwiftUI

// MARK: - ___VARIABLE_productName:identifier___ViewModel

protocol ___VARIABLE_productName:identifier___ViewModel: ObservableObject {
    var uiModel: ___VARIABLE_productName:identifier___Model { get }
    var isLoading: Bool { get }

    func viewDidAppear()
    func viewDidDisappear()

    func onSubmitTap()
}

// MARK: - Default___VARIABLE_productName:identifier___ViewModel

class Default___VARIABLE_productName:identifier___ViewModel: ___VARIABLE_productName:identifier___ViewModel {
    @Published var uiModel: ___VARIABLE_productName:identifier___Model = ___VARIABLE_productName:identifier___Model()
    @Published var isLoading: Bool = false

    private var cancellables = Set<AnyCancellable>()

    private let coordinator: ___VARIABLE_productName:identifier___Coordinator

    init(
        coordinator: ___VARIABLE_productName:identifier___Coordinator
    ) {
        self.coordinator = coordinator
    }

    func viewDidAppear() {
        // TODO: Handle when view did appear
    }

    func viewDidDisappear() {
        cancellables.removeAll()
    }

    private func setupSubscribers() {
        $uiModel
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
            }
            .store(in: &cancellables)
    }

    func onSubmitTap() {
        // TODO: Handle submitButtonTap
    }
}
