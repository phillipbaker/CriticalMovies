# Critical Movies

![Platform](https://img.shields.io/badge/platform-iOS-blue)
![Swift](https://img.shields.io/badge/Swift-5.0-orange)
![UIKit](https://img.shields.io/badge/UIKit-✓-blue)

An iOS app that displays New York Times movie reviews with a focus on Critics’ Picks.

I built it as a portfolio project to work with UIKit and modern collection views that use diffable data sources and compositional layouts. I thought something content-based
would be a good fit and I love movies.

&nbsp;

![cm-collage-3](https://github.com/phillipbaker/CriticalMovies/assets/16352712/906b2d7a-be6b-44fa-b7de-e0ad3a83e71b)

&nbsp;

## Features

- **Critics’ Picks feed** — a scrolling list of the latest reviews awarded a Critic’s Pick.
- **Search** — covers all New York Times movie reviews, with Critics’ Picks labelled.
- **Infinite scroll** — paginated requests that load more results as you scroll, with a message when there are no more.
- **In-app reading** — open the full review in an embedded web view without leaving the app.
- **Adaptive layouts** — respond to screen sizes and orientations.
- **Error handling** — for network requests and API responses.

## Tech Stack

- **Swift & UIKit** — built programmatically with Auto Layout constraints in code.
- **UICollectionView** — uses a diffable data source, multiple compositional layouts, and a generic, injectable cell shared between the Critics’ Picks and search screens.
- **Networking** — `URLSession` and `Codable`, with protocol-based URL construction.
- **WebKit** — an embedded `WKWebView` renders the full review. (An NYT subscription is required to read it.)
- **XCTest** — unit tests cover the view controllers, the search controller, the collection view and networking.

Movie reviews are provided by the [New York Times Article Search API](https://developer.nytimes.com/docs/articlesearch-product/1/overview).

## Architecture

The app follows **Model-View-Controller (MVC)**, with delegates for communication between layers
rather than a single controller doing everything.

| Piece | Responsibility |
| --- | --- |
| **Controllers** | `CriticsPicksController` and `SearchController` own a screen, hold a `MovieReviewService`, and drive their collection view through a delegate. |
| **Views** | A generic `MovieCollectionView<Cell>` wraps the diffable data source and compositional layout; `CriticsPicksCell` and `SearchResultCell` are self-sizing cells for an image, multi-line labels and a conditional Critic’s Pick badge. |
| **Model** | `Codable` types (`Article`, `Headline`, `Byline`, `Multimedia`, …) that decode the Article Search response and map to a `Movie` for display. |
| **Service** | A `MovieReviewService` protocol and `URLSession`-backed implementation load a `Resource`, decoupling data loading from the collection view. |

Networking was refactored away from a singleton, splitting data loading and image loading
into separate classes, and later migrated from a now-deprecated New York Times endpoint to
the Article Search API.

## Requirements

- Swift 5.0
- iOS 15.0+ deployment target
- Xcode (latest stable)

## Getting Started

1. Clone the repository:
   ```sh
   git clone https://github.com/phillipbaker/CriticalMovies.git
   cd CriticalMovies
   ```
2. Open the project in Xcode:
   ```sh
   open CriticalMovies.xcodeproj
   ```
3. Select the **CriticalMovies** scheme and run on a simulator or device.

There are no third-party dependencies and no manual setup. A demo New York Times API key is
bundled so the app runs out of the box.

## Testing

Run the test suite from the command line:

```sh
xcodebuild test \
  -project CriticalMovies.xcodeproj \
  -scheme CriticalMovies \
  -destination 'platform=iOS Simulator,name=iPhone 17'
```

Or run the tests in Xcode with <kbd>⌘</kbd>+<kbd>U</kbd>.

## License

© 2026 Phillip Baker. All rights reserved. Review data © The New York Times.
