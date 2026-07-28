//
//  VenuesHomeView.swift
//  MyVenues
//
//  Created by Usman on 03/02/2026.
//

import SwiftUI

// MARK: - HomeView

struct VenuesHomeView<ViewModel: VenuesViewModelProtocol>: View {
    @Environment(\.dsTheme) private var theme
    private let viewModel: ViewModel
    
    /// - Parameter viewModel: The view model that manages the state and logic for the venues home view.
    init(viewModel: ViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        NavigationStack {
            Group {
                content
            }
            .navigationTitle("venues_navigation_title")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(theme.colors.dsAccentColor, for: .navigationBar)
            .safeAreaInset(edge: .top, spacing: theme.spacing.xxs) {
                navBarSeparatorLine
            }
            .refreshable {
                await viewModel.refreshVenuesTracking()
            }
        }
        .task {
            await viewModel.startVenuesTracking()
        }
        .onDisappear(perform: viewModel.stopVenuesTracking)
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.viewState {
        case .loading:
            VenuesLoadingView()
        case .success(let venues):
            VenuesListView(venues: venues) { venue in
                viewModel.toggleFavourite(for: venue) // Toggle favorite status for the selected venue
            }
            .animation(.smooth, value: viewModel.viewState)
        case .failure(let message):
            VenuesFailureView(errorMessage: message) {
                viewModel.retryVenuesTracking() // Retry action when the retry button is tapped
            }
        case .empty:
            VenuesEmptyView()
        @unknown default:
            Text("venues_error_unknown_state")
        }
    }
    
    private var navBarSeparatorLine: some View {
        Rectangle()
            .fill(theme.colors.dsGray.ultraThin)
            .frame(height: 0.5)
    }
}

// MARK: - Venues ListView

fileprivate struct VenuesListView: View {
    @Environment(\.dsTheme) private var theme
    private let venues: [MV.UI.Venue]
    private let action: (MV.UI.Venue) -> Void
    
    init(
        venues: [MV.UI.Venue],
        action: @escaping (MV.UI.Venue) -> Void
    ) {
        self.venues = venues
        self.action = action
    }
    
    var body: some View {
        List(venues) { venue in
            VenueCardView(venue: venue, action: action)
                .listSectionSeparator(.hidden, edges: .top)
                .listRowBackground(theme.colors.dsTransparent)
                .listRowSeparatorTint(theme.colors.dsGray.light)
                .listRowInsets(
                    EdgeInsets(
                        top: theme.spacing.xs,
                        leading: theme.spacing.xs,
                        bottom: theme.spacing.xs,
                        trailing: theme.spacing.xs
                    )
                )
                .transition(.opacity.combined(with: .scale(scale: 0.95)))
        }
        .scrollIndicators(.hidden)
        .listStyle(.plain)
        .padding(.horizontal)
    }
}

// MARK: - Failure View

fileprivate struct VenuesFailureView: View {
    @Environment(\.dsTheme) private var theme
    private let errorMessage: String
    private let retryAction: () -> Void
    
    /// - Parameters:
    ///  - errorMessage: The error message to display when the venues fail to load.
    ///  - retryAction: The action to perform when the user taps the retry button.
    ///  - Returns: A view that displays the error message and a retry button.
    init(
        errorMessage: String,
        retryAction: @escaping () -> Void
    ) {
        self.errorMessage = errorMessage
        self.retryAction = retryAction
    }
    
    var body: some View {
        ContentUnavailableView {
            Label("venues_error_title", systemImage: "exclamationmark.triangle")
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("ax_venues_error_fetch_failed")
        } description: {
            DSText(
                text: errorMessage,
                textModel: .init(
                    style: theme.typography.body,
                    foregroundColor: theme.colors.dsSecondary,
                    alignment: .center,
                    accessibilityLabel: errorMessage
                )
            )
        } actions: {
            Button(action: retryAction) {
                DSText(
                    text: "venues_button_retry".localized,
                    style: theme.typography.body,
                    color: theme.colors.dsBlack,
                    accessibilityLabel: nil
                )
                .padding(.horizontal)
            }
            .buttonStyle(.bordered)
            .accessibilityLabel("ax_venues_button_retry_label")
            .accessibilityHint("ax_venues_button_retry_hint")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Empty View

fileprivate struct VenuesEmptyView: View {
    let message: String
    
    /// - Parameter message: The message to display when there are no venues available. Default is "venues_empty_state".
    init(
        message: String = "venues_empty_state"
    ) {
        self.message = message
    }
    
    var body: some View {
        ContentUnavailableView(message.localized, systemImage: "mappin.slash")
            .accessibilityElement(children: .combine)
            .accessibilityAddTraits(.isStaticText)
            .accessibilityLabel(message)
    }
}

// MARK: - Preview

#Preview {
    VenuesHomeView(viewModel: DependencyContainer.makeVenuesViewModel())
}

