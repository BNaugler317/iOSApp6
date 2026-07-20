import SwiftUI
import WebKit

// Displays a YouTube video page inside the app.
struct YouTubePlayerView: UIViewRepresentable {
    
    let videoID: String
    
    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        
        // Allows supported videos to play within the web view.
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = .all
        
        let webView = WKWebView(
            frame: .zero,
            configuration: configuration
        )
        
        webView.allowsBackForwardNavigationGestures = true
        
        return webView
    }
    
    func updateUIView(
        _ webView: WKWebView,
        context: Context
    ) {
        guard let url = URL(
            string: "https://www.youtube.com/watch?v=\(videoID)"
        ) else {
            return
        }
        
        // Prevents the page from reloading every time SwiftUI redraws.
        if webView.url != url {
            webView.load(URLRequest(url: url))
        }
    }
}
