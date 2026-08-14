//
//  SpellsNames.swift
//  SpellProject
//
//  Created by Giovana Fontes de Pinho Morais on 13/08/26.
//

import Foundation

enum SpellsNames: String, CaseIterable, Equatable, Sendable {
    case lumus
    case alohomora
    case bombarda
    case avadaKedavra

    var displayName: String {
        switch self {
        case .lumus: "Lumus"
        case .alohomora: "Alohomora"
        case .bombarda: "Bombarda"
        case .avadaKedavra: "Avada Kedavra"
        }
    }
    
    var description: String {
            switch self {
            case .lumus:
                "Ilumina a ponta da varinha, criando uma luz para enxergar no escuro."
            case .alohomora:
                "Destranca portas, fechaduras e cadeados."
            case .bombarda:
                "Provoca uma pequena explosão, usada para destruir objetos ou obstáculos."
            case .avadaKedavra:
                "A Maldição da Morte — uma das três Maldições Imperdoáveis."
            }
        }

        var iconName: String {
            switch self {
            case .lumus: "lightbulb.min.fill"
            case .alohomora: "lock.open.fill"
            case .bombarda: "flame.fill"
            case .avadaKedavra: "x.circle.fill"
            }
        }
}
