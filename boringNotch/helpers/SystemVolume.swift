//
//  SystemVolume.swift
//  boringNotch
//
//  Created by GitHub Copilot on 2025-08-08.
//

import Foundation
import CoreAudio
import Combine

enum SystemVolume {
    /// Get the current system output volume (0.0 ... 1.0)
    static func get() -> Double {
        if let coreAudioValue = getWithCoreAudio() { return coreAudioValue }
        if let appleScriptValue = getWithAppleScript() { return appleScriptValue }
        return 0.5
    }

    /// Set the current system output volume (0.0 ... 1.0)
    static func set(_ value: Double) {
        if !setWithCoreAudio(value) {
            _ = setWithAppleScript(value)
        }
    }
}

// MARK: - CoreAudio implementation

private extension SystemVolume {
    static func defaultOutputDeviceID() -> AudioDeviceID? {
        var deviceID = AudioDeviceID(0)
        var size = UInt32(MemoryLayout<AudioDeviceID>.size)
        var address = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDefaultOutputDevice,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )
        let status = AudioObjectGetPropertyData(
            AudioObjectID(kAudioObjectSystemObject),
            &address,
            0,
            nil,
            &size,
            &deviceID
        )
        return (status == noErr && deviceID != 0) ? deviceID : nil
    }

    static func hasVolumeProperty(_ deviceID: AudioDeviceID, channel: UInt32) -> Bool {
        var address = AudioObjectPropertyAddress(
            mSelector: kAudioDevicePropertyVolumeScalar,
            mScope: kAudioDevicePropertyScopeOutput,
            mElement: channel
        )
        return AudioObjectHasProperty(deviceID, &address)
    }

    static func getWithCoreAudio() -> Double? {
        guard let deviceID = defaultOutputDeviceID() else { return nil }

        // Prefer master element (0), else try channel 1 (left)
        let channels: [UInt32] = [kAudioObjectPropertyElementMain, 1]
        for ch in channels where hasVolumeProperty(deviceID, channel: ch) {
            var vol = Float32(0)
            var size = UInt32(MemoryLayout<Float32>.size)
            var address = AudioObjectPropertyAddress(
                mSelector: kAudioDevicePropertyVolumeScalar,
                mScope: kAudioDevicePropertyScopeOutput,
                mElement: ch
            )
            let status = AudioObjectGetPropertyData(deviceID, &address, 0, nil, &size, &vol)
            if status == noErr { return Double(max(0, min(1, vol))) }
        }
        return nil
    }

    @discardableResult
    static func setWithCoreAudio(_ value: Double) -> Bool {
        guard let deviceID = defaultOutputDeviceID() else { return false }
        let clamped = Float32(max(0, min(1, value)))
        var success = false

        // Try master element first, then set both left/right channels
        let targets: [UInt32] = [kAudioObjectPropertyElementMain, 1, 2]
        for ch in targets where hasVolumeProperty(deviceID, channel: ch) {
            var v = clamped
            var address = AudioObjectPropertyAddress(
                mSelector: kAudioDevicePropertyVolumeScalar,
                mScope: kAudioDevicePropertyScopeOutput,
                mElement: ch
            )
            let status = AudioObjectSetPropertyData(deviceID, &address, 0, nil, UInt32(MemoryLayout<Float32>.size), &v)
            success = success || (status == noErr)
        }
        return success
    }
}

// MARK: - AppleScript fallback

private extension SystemVolume {
    static func getWithAppleScript() -> Double? {
        let script = "get output volume of (get volume settings)"
        guard let desc = try? awaitResult(script) else { return nil }
        let intVal = desc.int32Value
        return Double(intVal) / 100.0
    }

    @discardableResult
    static func setWithAppleScript(_ value: Double) -> Bool {
        let vol = Int((max(0, min(1, value))) * 100)
        let script = "set volume output volume \(vol)"
        return (try? awaitVoid(script)) != nil
    }

    // Run NSAppleScript synchronously on a background thread
    static func awaitResult(_ script: String) throws -> NSAppleEventDescriptor {
        var result: NSAppleEventDescriptor?
        var caughtError: Error?
        let semaphore = DispatchSemaphore(value: 0)
        Task {
            do {
                result = try await AppleScriptHelper.execute(script)
            } catch {
                caughtError = error
            }
            semaphore.signal()
        }
        semaphore.wait()
        if let error = caughtError { throw error }
        return result ?? NSAppleEventDescriptor()
    }

    @discardableResult
    static func awaitVoid(_ script: String) throws -> Void {
        var caughtError: Error?
        let semaphore = DispatchSemaphore(value: 0)
        Task {
            do {
                try await AppleScriptHelper.executeVoid(script)
            } catch {
                caughtError = error
            }
            semaphore.signal()
        }
        semaphore.wait()
        if let error = caughtError { throw error }
    }
}

// MARK: - System Volume Monitor (publishes live changes)

final class SystemVolumeMonitor: ObservableObject {
    static let shared = SystemVolumeMonitor()
    @Published private(set) var volume: Double = SystemVolume.get()

    private var timer: Timer?

    private init() {
        startCoreAudioListener()
        startAppleScriptPollingFallback()
    }

    // Public setter passthrough (keeps state consistent)
    func set(_ value: Double) {
        SystemVolume.set(value)
        DispatchQueue.main.async { self.volume = SystemVolume.get() }
    }

    // MARK: CoreAudio notifications
    private func startCoreAudioListener() {
        guard let deviceID = SystemVolume.defaultOutputDeviceID() else { return }

        var address = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDefaultOutputDevice,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )

        let listenerBlock: AudioObjectPropertyListenerBlock = { [weak self] _, _ in
            guard let self else { return }
            DispatchQueue.main.async { self.volume = SystemVolume.get() }
        }

        AudioObjectAddPropertyListenerBlock(AudioObjectID(kAudioObjectSystemObject), &address, DispatchQueue.global(), listenerBlock)

        // Also listen to the device's output volume changes on master/left/right when available
        let channels: [UInt32] = [kAudioObjectPropertyElementMain, 1, 2]
        for ch in channels {
            var volAddr = AudioObjectPropertyAddress(
                mSelector: kAudioDevicePropertyVolumeScalar,
                mScope: kAudioDevicePropertyScopeOutput,
                mElement: ch
            )
            AudioObjectAddPropertyListenerBlock(deviceID, &volAddr, DispatchQueue.global(), listenerBlock)
        }
    }

    // MARK: AppleScript polling fallback (very light)
    private func startAppleScriptPollingFallback() {
        timer?.invalidate()
        // Poll slowly to catch keyboard changes if CoreAudio listener doesn't fire in some configs
        timer = Timer.scheduledTimer(withTimeInterval: 0.6, repeats: true) { [weak self] _ in
            guard let self else { return }
            let v = SystemVolume.get()
            if abs(v - self.volume) > 0.001 {
                DispatchQueue.main.async { self.volume = v }
            }
        }
        RunLoop.main.add(timer!, forMode: .common)
    }

    deinit {
        timer?.invalidate()
    }
}
