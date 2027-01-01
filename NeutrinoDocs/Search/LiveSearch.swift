import Foundation

// MARK: - LiveSearch

/// The as-you-type search behind every search field in the app: the Search tab and the field on the
/// Home list. Both answer a query the same way, so they share this rather than each keeping a copy.
///
/// Everything is answered on the device, so the list tracks the keystroke.
@MainActor
final class LiveSearch: ObservableObject {

    @Published var query = ""
    @Published var filters = SearchFilters.unfiltered
    @Published private(set) var results: [SearchResult] = []

    /// True when nothing is typed and no filter is set: there is no search to show.
    var isIdle: Bool {
        query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !filters.isActive
    }

    /// Re-runs the search for the current query and filters. Call it whenever either changes.
    func run(using searchService: SearchService) {
        results = searchService.searchEverywhere(query, filters: filters)
    }
}
