//
//  SpellResult.swift
//  SpellProject
//
//  Created by Giovana Fontes de Pinho Morais on 13/08/26.
//

import Foundation
import SwiftUI

struct SpellResult: View {

    let soundResult: String
    @Binding var path: NavigationPath

    private var spell: SpellsNames? {
        SpellsNames.allCases.first {
            $0.rawValue.caseInsensitiveCompare(soundResult) == .orderedSame
        }
    }

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

//            Image(systemName: "wand.and.stars")
//                .resizable()
//                .aspectRatio(contentMode: .fit)
//                .frame(width: 120, height: 120)
//                .foregroundColor(.purple)
            if let spell {
                Text("Feitiço reconhecido:")
                    .font(.headline)
                    .foregroundColor(.secondary)
                
                Image(systemName: spell.iconName)
                    .resizable()
//                    .aspectRatio(contentMode: .fit)
                    .frame(width: 120, height: 120)
                    .foregroundStyle(Color.purple)
                
                Text(spell.displayName)
                    .font(.largeTitle)
                    .bold()
                
                Text(spell.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
            } else {
                Text(spell?.displayName ?? "Feitiço não identificado")
                    .font(.largeTitle)
                    .bold()
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            Spacer()

            Button(action: {
                // Esvazia o path inteiro: volta direto pra Home,
                // pulando a tela de gravação.
                path.removeLast(path.count)
            }) {
                Text("Conjurar novo feitiço")
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.purple)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding()
        }
        .padding()
        .navigationBarBackButtonHidden(true)
        .onAppear {
            if spell == .lumus {
                TorchController.setTorch(on: true)
            }
        }
        .onDisappear {
            TorchController.setTorch(on: false)
        }
    }
}

struct SpellResult_Previews: PreviewProvider {
    static var previews: some View {
        SpellResult(soundResult: "lumus", path: .constant(NavigationPath()))
    }
}
