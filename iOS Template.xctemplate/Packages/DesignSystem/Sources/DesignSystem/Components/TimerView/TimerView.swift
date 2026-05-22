//
//  File.swift
//
//
//  Created by Yusuf Tekin on 16.03.2024.
//

import Combine
import Localization
import SwiftUI

public struct TimerView: View {
    var durationTime: Int = 0

    @Binding var timedOut: Bool
    @State private var remainingTime: Int = 5
    @State private var startDate: Date = Date()
    let timer = Timer.publish(every: 0.1, on: .main, in: .common).autoconnect()

    public init(
        timedOut: Binding<Bool>,
        durationTime: Int
    ) {
        _timedOut = timedOut
        self.durationTime = durationTime
    }

    public var body: some View {
        HStack {
            Text(String(
                format: Localization.Date.formatSecondShort,
                remainingTime.description
            ))
            .onReceive(timer) { _ in
                let duration = Date().timeIntervalSince(startDate)
                remainingTime = max(durationTime - Int(duration), 0)
                if remainingTime <= 0 {
                    timedOut = true
                    stopTimer()
                }
            }
            .onChange(of: timedOut) { value in
                if !value {
                    restartTimer()
                }
            }
            .onAppear {
                restartTimer()
            }
            .onDisappear {
                stopTimer()
            }
        }
    }

    func restartTimer() {
        // Stop the current timer
        stopTimer()

        // Reset the remaining time and start date
        remainingTime = durationTime
        startDate = Date()

        // Start the timer again
        _ = timer.upstream.connect()
    }

    func stopTimer() {
        timer.upstream.connect().cancel()
    }
}

struct TimerView_Preview: PreviewProvider {
    static var previews: some View {
        TimerView(timedOut: .constant(false), durationTime: 60)
    }
}
