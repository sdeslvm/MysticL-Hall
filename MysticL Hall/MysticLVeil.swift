import Foundation
import SwiftUI

struct MysticLEntryScreen: View {
    @StateObject private var loader: MysticLWebLoader

    init(loader: MysticLWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            MysticLWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                MysticLProgressIndicator(value: percent)
            case .failure(let err):
                MysticLErrorIndicator(err: err)  // err теперь String
            case .noConnection:
                MysticLOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct MysticLProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            MysticLLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct MysticLErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct MysticLOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
