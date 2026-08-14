//
//  HomeSpell.swift
//  SpellProject
//
//  Created by Giovana Fontes de Pinho Morais on 13/08/26.
//

import Foundation
import SwiftUI

/// Telas possíveis dentro do fluxo de gravação/reconhecimento de feitiços.
enum AppRoute: Hashable {
    case recorder
    case result(String)
}

struct HomeSpell: View {
    @StateObject var viewModel = RecordingsListViewModel()
    @State private var path = NavigationPath()
    @State private var renameIndex: Int?
    @State private var newName = ""
    @State private var isRenameViewPresented = false
    
    var body: some View {
        NavigationStack(path: $path) {
            VStack {
                Spacer()
                Image(systemName: "wand.and.sparkles.inverse")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 175, height: 175) // Adjust size as needed
                Text("Segure o botão e conjure o feitiço!")
                    .font(.headline)
                    .frame(width: 300)
                    .padding(.top, 50)
                Spacer()

                Button(action: {
                    path.append(AppRoute.recorder)
                }) {
                    Image(systemName: "mic.fill")
                        .font(.title)
                        .padding()
                        .background(Color.purple)
                        .foregroundColor(.white)
                        .clipShape(Circle())
                        .padding()
                }
            }
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .recorder:
                    RecorderView(
                        viewModel: RecorderViewModel(),
                        path: $path,
                        classificationService: Classifier()
                    )
                case .result(let soundResult):
                    SpellResult(soundResult: soundResult, path: $path)
                }
            }
            .onChange(of: path) { newPath in
                // Quando o path esvazia, o usuário voltou pra Home
                if newPath.isEmpty {
                    viewModel.fetchRecordings()
                }
            }
            .onAppear {
//                viewModel.fetchRecordings()
            }
        }
    }
    
    /// Deletes recordings at the specified offsets.
    ///
    /// - Parameter offsets: Index set of recordings to delete.
//    private func deleteRecordings(at offsets: IndexSet) {
//        offsets.forEach { index in
//            viewModel.deleteRecording(at: index)
//        }
//    }
    
    /// Formats the date from the given URL.
    ///
    /// - Parameter url: URL of the recording file.
    /// - Returns: Formatted date string based on the recording's timestamp.
    private func formatDate(from url: URL) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyyMMddHHmmss"
        let fileName = url.lastPathComponent
        let timestampString = fileName.replacingOccurrences(of: "recording_", with: "").replacingOccurrences(of: ".m4a", with: "")
        
        if let date = dateFormatter.date(from: timestampString) {
            dateFormatter.dateStyle = .medium
            dateFormatter.timeStyle = .short
            return dateFormatter.string(from: date)
        }
        return "Unknown date"
    }
}

/// Previews for `RecordingsListView`.
struct NoRecordingsView_Previews: PreviewProvider {
    static var previews: some View {
        HomeSpell()
    }
}
