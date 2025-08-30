//
//  MusicVolumeView.swift
//  boringNotch
//
//  Created by GitHub Copilot on 2025-08-08.
//  Added in fork by Edmon (https://github.com/Edmon02/boring.notch) – feature: optional system volume slider.
//

import SwiftUI

struct MusicVolumeView: View {
    @ObservedObject private var volMon = SystemVolumeMonitor.shared
    @State private var volume: Double = SystemVolume.get()
    @State private var isDragging: Bool = false

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: volumeSymbol(volume))
                .symbolVariant(volume > 0 ? .fill : .slash)
                .frame(width: 16)
                .foregroundStyle(.white)
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(.gray.opacity(0.25))
                    Capsule()
                        .fill(AnyShapeStyle(LinearGradient(
                            colors: [.white, .white.opacity(0.3)],
                            startPoint: .trailing,
                            endPoint: .leading
                        )))
                        .frame(width: max(4, CGFloat(volume) * geo.size.width))
                        .shadow(color: .white.opacity(0.35), radius: 6, x: 2, y: 0)
                }
                .frame(height: isDragging ? 8 : 6)
                .contentShape(Rectangle())
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { g in
                            withAnimation(.snappy) { isDragging = true }
                            let v = max(0, min(1, g.location.x / geo.size.width))
                            volume = v
                            volMon.set(v)
                        }
                        .onEnded { _ in
                            withAnimation(.snappy) { isDragging = false }
                        }
                )
            }
            .frame(height: 10)
            .accessibilityValue(Text("Volume \(Int(volume * 100)) percent"))
            .help("System volume")
            Image(systemName: "speaker.wave.3.fill")
                .frame(width: 16)
                .foregroundStyle(.white)
        }
        .font(.system(size: 11, weight: .medium))
        .padding(.vertical, 6)
        .onReceive(volMon.$volume) { newV in
            if !isDragging { volume = newV }
        }
    }

    private func volumeSymbol(_ v: Double) -> String {
        if v <= 0.001 { return "speaker" }
        if v < 0.33 { return "speaker.wave.1" }
        if v < 0.66 { return "speaker.wave.2" }
        return "speaker.wave.3"
    }
}

#Preview {
    ZStack { Color.black }
        .overlay(MusicVolumeView().padding())
        .frame(width: 260, height: 60)
}
