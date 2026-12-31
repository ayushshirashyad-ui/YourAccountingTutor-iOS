import Foundation

enum ContentLoader {
    /// Scans the app bundle's `Curriculum` folder for all `*.json` files,
    /// decodes them as `ChapterDocument`, and sorts by `chapterNumber` ascending.
    /// Returns `[]` safely when the folder is missing or empty.
    static func loadChapters(in bundle: Bundle = .main, subdirectory: String = "Curriculum") -> [ChapterDocument] {
        guard let urls = bundle.urls(forResourcesWithExtension: "json", subdirectory: subdirectory),
              !urls.isEmpty else {
            return []
        }
        return decodeChapters(from: urls)
    }

    static func decodeChapters(from urls: [URL]) -> [ChapterDocument] {
        let decoder = JSONDecoder()
        var chapters: [ChapterDocument] = []

        for url in urls {
            do {
                let data = try Data(contentsOf: url)
                let doc = try decoder.decode(ChapterDocument.self, from: data)
                chapters.append(doc)
            } catch {
                #if DEBUG
                print("[ContentLoader] Failed to decode \(url.lastPathComponent): \(error)")
                #endif
            }
        }

        return chapters.sorted { $0.chapterNumber < $1.chapterNumber }
    }
}
