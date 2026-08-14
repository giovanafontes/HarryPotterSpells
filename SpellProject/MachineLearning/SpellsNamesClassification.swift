//
//  SpellsNamesClassification.swift
//  SpellProject
//
//  Created by Giovana Fontes de Pinho Morais on 13/08/26.
//

import CoreML
import Foundation
import AVKit
import SoundAnalysis

enum ClassificationError: Error {
    case message(String)
}

struct ClassificationResult: Equatable {
    let spell: SpellsNames
    let confidence: Double
}

/// An observer that receives results from a classify sound request.
class ResultsObserver: NSObject, SNResultsObserving {
    
    var soundResult = ""
    
    /// Notifies the observer when a request generates a prediction.
    func request(_ request: SNRequest, didProduce result: SNResult) {
        // Downcast the result to a classification result.
        guard let result = result as? SNClassificationResult else  { return }

        // Get the prediction with the highest confidence.
        guard let classification = result.classifications.first else { return }

        // Get the starting time.
        let timeInSeconds = result.timeRange.start.seconds

        soundResult = classification.identifier
        
        // Convert the time to a human-readable string.
        let formattedTime = String(format: "%.2f", timeInSeconds)
        print("Analysis result for audio at time: \(formattedTime)")

        // Convert the confidence to a percentage string.
        let percent = classification.confidence * 100.0
        let percentString = String(format: "%.2f%%", percent)

//        let prediction = ClassificationResult(spell: SpellsNames(rawValue: classification.identifier)!, confidence:
//        classification.confidence)
        
        // Print the classification's name (label) with its confidence.
//        print("\(classification.identifier): \(percentString) confidence.\n")
    }

    /// Notifies the observer when a request generates an error.
    func request(_ request: SNRequest, didFailWithError error: Error) {
        print("The analysis failed: \(error.localizedDescription)")
    }

    /// Notifies the observer when a request is complete.
    func requestDidComplete(_ request: SNRequest) {
        print("The request completed successfully!")
    }
}

class Classifier {
    let resultsObserver = ResultsObserver()

    var result = ""
    
    func classify(_ audioURL: URL) throws {
        let model = try loadModel()
        let request = try makeClassificationRequest(customModel: model)
        let analyser = try createAnalyzer(audioFileURL: audioURL)
        try analyser?.add(request, withObserver: resultsObserver)
        analyser!.analyze()
        
        result = resultsObserver.soundResult
    }

    // MARK: 1 — Carregar o modelo
    private func loadModel() throws -> MLModel {
        guard let modelURL = Bundle.main.url(
            forResource: "fourSpells",
            withExtension: "mlmodelc"
        ) else {
            throw ClassificationError.message("O arquivo do modelo não foi encontrado no bundle.")
        }
        do {
            return try MLModel(contentsOf: modelURL)
        } catch {
            throw ClassificationError.message("O modelo não pôde ser carregado: \(error.localizedDescription)")
        }
    }

    // MARK: 2 — Criar a requisição
    private func makeClassificationRequest(customModel: MLModel? = nil) throws -> SNClassifySoundRequest {
        if let model = customModel {
            let customRequest = try SNClassifySoundRequest(mlModel: model)
            return customRequest
        }
        // Create a request with the Sound Analysis model.
        let version1 = SNClassifierIdentifier.version1
        let request = try SNClassifySoundRequest(classifierIdentifier: version1)
        return request
    }
    
    func createAnalyzer(audioFileURL: URL) throws -> SNAudioFileAnalyzer? {
        return try SNAudioFileAnalyzer(url: audioFileURL)
    }
}


    
