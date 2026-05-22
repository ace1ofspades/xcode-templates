//
//  HeroComponentViewModel.swift
//
//
//  Created by Yusuf Tekin on 2.04.2024.
//

import Combine
import SwiftUI

// MARK: - HeroComponentViewModel

public protocol HeroViewModel: ObservableObject {
    var uiModel: HeroModel { get }
    var isLoading: Bool { get }
    var selectedTabIndex: Int { get set }

    func viewDidAppear()
    func viewDidDisappear()
    func didHeroTap(_ item: HeroModel.Data)
}

// MARK: - DefaultHeroComponentViewModel

public class DefaultHeroViewModel: HeroViewModel {
    @Published public var uiModel: HeroModel
    @Published public var isLoading: Bool = false
    @Published public var selectedTabIndex: Int = 0

    private var cancellables = Set<AnyCancellable>()
    private let fetchDataSubject = PassthroughSubject<Void, Never>()

    public init(
        uiModel: HeroModel = .default
    ) {
        self.uiModel = uiModel
    }

    public func viewDidAppear() {
        // TODO: trigger when view did appear
    }

    public func viewDidDisappear() {
        cancellables.removeAll()
    }

    public func didHeroTap(_ item: HeroModel.Data) {
        guard let url = item.url else { return }
        
        if item.isExternal {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            }
        } else {
            if let scheme = URL.urlScheme, (url.scheme == "http" || url.scheme == "https") {
                var deeplink = URLComponents(url: url, resolvingAgainstBaseURL: true)!
                
                deeplink.scheme = scheme
                
                if let deeplinkURL = deeplink.url {
                    UIApplication.shared.open(deeplinkURL)
                }
            } else {
                UIApplication.shared.open(url)
            }
        }
    }
}
