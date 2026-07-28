//
//  VenuesLoadingView.swift
//  MyVenues
//
//  Created by Usman on 10/02/2026.
//

import SwiftUI

// MARK: - Loading View

struct VenuesLoadingView: View {
    @Environment(\.dsTheme) private var theme
    
    var body: some View {
        List(0..<8, id: \.self) { _ in
            VenueSkeletonRow()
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

// MARK: - Skeleton

fileprivate struct VenueSkeletonRow: View {
    @Environment(\.dsTheme) private var theme
    @State private var phase: CGFloat = 0
    
    var body: some View {
        HStack(alignment: .center, spacing: theme.spacing.md) {
            // Placeholder for the image with shimmer effect
            
            RoundedRectangle(cornerRadius: theme.cornerRadius.r3)
                .fill(theme.colors.dsGray.light)
                .frame(width: theme.dimensions.md, height: theme.dimensions.md)
                .shimmer(phase: phase)
                .overlay(
                    RoundedRectangle(cornerRadius: theme.cornerRadius.r3)
                        .stroke(theme.colors.dsGray.light, lineWidth: 0.5)
                )
            
            VStack(alignment: .leading, spacing: theme.spacing.xs) {
                GeometryReader { proxy in
                    
                    // Placeholder for the text with shimmer effect
                    
                    VStack(alignment: .leading, spacing: theme.spacing.xxs) {
                        
                        // Headline placeholder
                        
                        RoundedRectangle(cornerRadius: theme.cornerRadius.r2)
                            .fill(theme.colors.dsGray.light)
                            .frame(width: proxy.size.width * 0.78, height: 16)
                            .shimmer(phase: phase)
                        
                        // Description placeholder
                        
                        RoundedRectangle(cornerRadius: theme.cornerRadius.r2)
                            .fill(theme.colors.dsGray.ultraThin)
                            .frame(width: proxy.size.width * 0.56, height: 12)
                            .shimmer(phase: phase)
                    }
                }
                .frame(height: theme.dimensions.ssm)
            }
            
            Spacer()
            
            // Placeholder for the favourite button with shimmer effect
            RoundedRectangle(cornerRadius: theme.cornerRadius.r2)
                .fill(theme.colors.dsGray.light)
                .frame(width: theme.dimensions.xs, height: theme.dimensions.xs)
                .shimmer(phase: phase)
        }
        .padding(.vertical, theme.spacing.xs)
    }
}

// MARK: - Preview

#Preview {
    VenuesLoadingView()
}
