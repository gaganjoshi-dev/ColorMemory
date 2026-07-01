//
//  SoundPlayer.swift
//  ColorMemory
//
//  Created by gagan joshi on 2026-07-01.
//

import AudioToolbox

enum SoundPlayer {

    static func playFlip() {
        AudioServicesPlaySystemSound(1104)
    }

    static func playMatch() {
        AudioServicesPlaySystemSound(1057)
    }

    static func playMismatch() {
        AudioServicesPlaySystemSound(1053)
    }

    static func playFinished() {
        AudioServicesPlaySystemSound(1025)
    }
}
