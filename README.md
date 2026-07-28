# Wolt Mobile app assignment

## Concept

A user is walking around the Helsinki city center looking for a place to eat.

## Task

### Description

Create an application that performs the following functions:

1. Continuously display a list of up to 15 venues near the user’s current location. If the API returns more than 15 venues display only the first 15 from the list.
2. The user’s location should update every 10 seconds to the next coordinate in the provided input list (in this document). After the last location in the list, the app should loop back to the first location and repeat the sequence.
3. The venue list should automatically refresh to reflect the new location with a smooth transition animation to enhance visual appeal.
4. Each venue should have a “Favourite” action that toggles (true/false) and changes the icon depending on the state. The app must remember these favorite states and reapply them to venues that appear again even after the app is restarted.

### Location Update Timeline Explanation

| Time passed after opening the app | Current location |
|-----------------------------------|------------------|
| 0 seconds                         | `locations[0]`   |
| 10 seconds                        | `locations[1]`   |
| 20 seconds                        | `locations[2]`   |
| ...                               | ...              |
| (10 * locationsCount) seconds     | `locations[0]` (looped) |

- **0 seconds**: Display venues near `locations[0]`.
- **10 seconds**: Update display to venues near `locations[1]`.
- **20 seconds**: Update display to venues near `locations[2]`.
- Continue updating every 10 seconds until the end of the list is reached, then loop back to `locations[0]` and repeat.

## API Endpoint

`GET https://restaurant-api.wolt.com/v1/pages/restaurants?lat=60.170187&lon=24.930599`

### Important fields in response (JSON)

| Path / Key                                | Meaning                           |
|-------------------------------------------|-----------------------------------|
| `sections -> items -> venue -> id`        | Unique ID of the venue            |
| `sections -> items -> venue -> name`      | Name of the venue                 |
| `sections -> items -> venue -> short_description` | Description of the venue       |
| `sections -> items -> image -> url`       | Image URL for the venue           |

### Coordinates (latitude, longitude)

- `60.169418, 24.931618`
- `60.169818, 24.932906`
- `60.170005, 24.935105`
- `60.169108, 24.936210`
- `60.168355, 24.934869`
- `60.167560, 24.932562`
- `60.168254, 24.931532`
- `60.169012, 24.930341`
- `60.170085, 24.929569`

## Example Assets

- [Favorite (true)](https://fonts.google.com/icons?selected=Material+Icons:favorite) ![Favorite Icon](/assets/favorite_icon.svg)
- [Favorite (false)](https://fonts.google.com/icons?selected=Material+Icons:favorite_border) ![Unfavorite Icon](/assets/favorite_border_icon.svg)

## Example of Minimal Design

![Minimal Design Example](./assets/minimal_design.png)

## How to do it in practice

1. Clone this repository
2. Checkout a new branch git checkout -b my-implementation
3. Implement your solution and push the changes to your branch
4. Once you're done
    1. Open a PR (pull request). Feel free to add comments in the PR.
    2. Inform the recruiter that you've finished the assignment

## What we appreciate as reviewers

We value your effort in developing a feature-ready and fully functional submission for release, which we expect to be well-structured, clean code of good quality, testable and reactive, with some test coverage, as well as incorporating creative and well-designed UI/UX elements including some animation, mirroring how real product features are developed

## FAQ

**Does my app need to support different screen orientations?**

No, portrait mode is sufficient.

**Do I need to strictly follow the design example?**

The provided mockup is just a suggestion. Feel free to design the UI your own way as long as it contains the same information.

## Notes from the applicant

### Project Summary

I implemented the assignment using SwiftUI with a clean architecture (`UI -> Domain (UseCase) -> Data (Repository)`) and dependency injection through a small container.  
The goal was to keep the feature testable, scalable, easy to read and maintain.

### Architecture and Decisions

- `MVVM` in the presentation layer with `VenuesViewModel` as the single state owner.
- `UseCase` layer contains business rules:
  - limit list to first `15` venues
  - merge persisted favourites into latest API results
- `Repository` layer handles:
  - network reachability check
  - request building and response decoding
- Location updates are simulated by a dedicated location service that emits values via `AsyncStream`.
- Networking module is added as a local SPM package and uses `URLSession` with proper error handling.
- Concurrency uses Swift async/await and actor-based components (`LocationService`, `FavouriteLocalRepository`) to avoid data races.

### Key Features Implemented

- Automatic venue refresh based on simulated location updates every 10 seconds.
- Location sequence loops after the last coordinate.
- Venue list capped to a maximum of 15 items.
- Favourite toggle with immediate UI update.
- Favourite persistence using `UserDefaults`, favourite state is restored when venues reappear and after app restart.
- Pull-to-refresh support.
- Loading, success, empty, and failure UI states.
- Swift Namespaces for better code organization and readability and normalization of types across layers.
- Smooth venues list transitions and favourite button interactions.
- Unit tests added for `ViewModel`, `UseCase`, and `Repository`.

### UI/UX Notes

- Added a minimalistic design-system component with tokens for spacing, typography, colors, and radius to ensure consistency and maintainability.
- Focused on clean coding, hierarchy and simplicity in the UI:
  - List of venues with image, name, description and favourite button
  - A clear and simple loading state with skeleton placeholders and shimmer effect. 
  - Minimalistic error and UI states.
- Accessibility improvements included labels/hints for multiple UI elements.
- Support for both light and dark modes.

### Future Improvements

- Current behavior stops continuous location tracking on fetch failure,then waits for error recovery.  
    - For production:
    - 1. I would add better backoff and retry logic.
    - 2. Offline support with cached venues and a clear offline state in the UI.
    - 3. Optimize api fetching with E-Tages or Last-Modified headers to avoid unnecessary network calls when location changes but venues haven't changed.
    - 4. Add a more robust persistence layer for favourites, potentially using CoreData or Swift Data.
- Design-System is very minimal and could be expanded with more components, tokens and theming capabilities.
- Retry action currently can be improved further with stronger guard/debounce against repeated taps.
- Additional tests can be added for:
  - timed location loop behavior over multiple cycles
  - UI state transitions and switching between them.
  - failure recovery scenarios
  - networking module edge cases like decoding errors, unexpected response formats

### What I optimized for

- Correctness against assignment requirements
- Separation of concerns and testability
- Readable, maintainable Swift code with clear feature boundaries

### Requirements

- Xcode 16+
- iOS 17+
- Swift 6.0+

