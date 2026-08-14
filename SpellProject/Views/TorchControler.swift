//
//  TorchControler.swift
//  SpellProject
//
//  Created by Giovana Fontes de Pinho Morais on 13/08/26.
//

import AVFoundation

enum TorchController {
    // Liga ou desliga a lanterna
    static func setTorch(on: Bool) {
        guard let device = AVCaptureDevice.default(for: .video), device.hasTorch else {
            print("Este dispositivo não tem lanterna")
            return
        }
        do {
            try device.lockForConfiguration()
            device.torchMode = on ? .on : .off
            device.unlockForConfiguration()
        } catch {
            print("Não foi possível controlar a lanterna: \(error.localizedDescription)")
        }
    }
}
