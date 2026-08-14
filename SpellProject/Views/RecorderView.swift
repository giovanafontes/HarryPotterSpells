//
//  RecorderView.swift
//  SpellProject
//
//  Created by Giovana Fontes de Pinho Morais on 13/08/26.
//

import Foundation
import SwiftUI

struct RecorderView: View {
    @ObservedObject var viewModel: RecorderViewModel
    @Binding var path: NavigationPath
    
    @State private var soundResult: String = ""
    
    let classificationService: Classifier
    
    var body: some View {
        VStack {
            Spacer()
            // Hearing indicator image
            Image(systemName: "ear.badge.waveform")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 175, height: 175) // Adjust size as needed
                .padding()
            Text(viewModel.recordingDurationFormatted)
                .font(.largeTitle)
                .padding()
            VolumeMeterView(levels: viewModel.audioLevels)
                .frame(height: 100)
                .padding()
            Spacer()
            
            HStack {
                if viewModel.recordingState != .idle {
                    Button(action: {
                        viewModel.stopRecording()
                        if let url = viewModel.recordings.last {
                            captureAndClassify(from: url)
                        }
                        path.append(AppRoute.result(soundResult))
                    }) {
                        Text("Stop")
                            .font(.headline)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Gravando...") // Title for the RenameRecordingView
        .onDisappear {
            viewModel.stopRecording() // Ensure recording stops when view disappears
        }
    }
    
    func captureAndClassify(from url: URL) {
        do {
            let _: () = try classificationService.classify(url)
            soundResult = classificationService.result
            print(soundResult)
        } catch {
            print(error)
        }
    }
}

/// Previews for `RecorderView`.
struct RecorderView_Previews: PreviewProvider {
    static var previews: some View {
        RecorderView(
            viewModel: RecorderViewModel(),
            path: .constant(NavigationPath()),
            classificationService: Classifier()
        )
    }
}
