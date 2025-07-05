//
//  main.swift
//  ForceQUIT - Elegant macOS Force Quit Utility
//
//  Neo-Noir Glass Monitor design system applied to SwiftUI
//

import Foundation
import AppKit
import SwiftUI

// MARK: - Design System Tokens

/// Neo-Noir Glass Monitor color palette
struct Theme {
    // Backgrounds
    static let bgVoid       = Color(hex: 0x0A0B0E)
    static let bgSurface    = Color(hex: 0x111214)
    static let bgCard       = Color(hex: 0x141518)
    static let bgCardHover  = Color(hex: 0x1A1B1F)
    static let bgSidebar    = Color(hex: 0x0D0E10)
    static let bgTertiary   = Color(hex: 0x18191C)
    static let bgInput      = Color(hex: 0x18191C)

    // Typography
    static let textPrimary   = Color(hex: 0xE8E8EC)
    static let textSecondary = Color(hex: 0x9A9AA6)
    static let textMuted     = Color(hex: 0x5C5C6A)
    static let textDim       = Color(hex: 0x44444E)
    static let textHeading   = Color(hex: 0xF4F4F7)

    // Accents
    static let accentTeal     = Color(hex: 0x14B8A6)
    static let accentTealHover = Color(hex: 0x0D9488)
    static let accentTealDim  = Color(hex: 0x14B8A6).opacity(0.12)
    static let accentTealGlow = Color(hex: 0x14B8A6).opacity(0.25)
    static let accentBlue     = Color(hex: 0x06B6D4)
    static let accentPurple   = Color(hex: 0x8B5CF6)

    // Status
    static let success = Color(hex: 0x10B981)
    static let warning = Color(hex: 0xF59E0B)
    static let error   = Color(hex: 0xEF4444)

    // Borders
    static let borderSubtle = Color(hex: 0x1E1E24)
    static let borderLight  = Color(hex: 0x2A2A30)
    static let glassBorder  = Color.white.opacity(0.05)
    static let glassHighlight = Color.white.opacity(0.06)
    static let glassBg      = Color.white.opacity(0.03)

    // Radius
    static let radiusSm: CGFloat   = 6
    static let radiusMd: CGFloat   = 10
    static let radiusCard: CGFloat = 14
    static let radiusXl: CGFloat   = 20

    // Gradients
    static let gradientCard = LinearGradient(
        colors: [Color(hex: 0x141518), Color(hex: 0x18191C)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    static let gradientBg = LinearGradient(
        colors: [Color(hex: 0x0A0B0E), Color(hex: 0x0F1012)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    static let gradientButton = LinearGradient(
        colors: [Color(hex: 0x14B8A6), Color(hex: 0x0D9488)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
}

// MARK: - App Constants

private let appVersion = "2.0.0"
private let appDescription = "A macOS force quit utility with a dark, modern UI"
private let appAuthor = "Jason Paul Michaels"
private let appEmail = "software@jasonpaulmichaels.co"
private let appGitHub = "https://github.com/sanchez314c/force-quit"

// MARK: - Color Extension

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: alpha
        )
    }
}

// MARK: - ForceQUITApp

@main
struct ForceQUITApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowStyle(.hiddenTitleBar)
    }
}

// MARK: - App Delegate

class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: true)
        // Style the window for Neo-Noir: dark background, no shadow
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if let window = NSApp.windows.first {
                window.backgroundColor = NSColor(red: 0.04, green: 0.043, blue: 0.055, alpha: 1.0)
                window.isOpaque = false
                window.hasShadow = true
            }
        }
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}

// MARK: - Glass Card Modifier

struct GlassCard: ViewModifier {
    var isHovered: Bool = false

    func body(content: Content) -> some View {
        content
            .background(
                ZStack {
                    // Card gradient background
                    RoundedRectangle(cornerRadius: Theme.radiusCard)
                        .fill(Theme.gradientCard)

                    // Glass border
                    RoundedRectangle(cornerRadius: Theme.radiusCard)
                        .stroke(isHovered ? Theme.borderLight : Theme.glassBorder, lineWidth: 1)

                    // Inner highlight — glass edge (top 1px glow)
                    VStack {
                        LinearGradient(
                            colors: [.clear, Theme.glassHighlight, .clear],
                            startPoint: .leading, endPoint: .trailing
                        )
                        .frame(height: 1)
                        Spacer()
                    }
                    .clipShape(RoundedRectangle(cornerRadius: Theme.radiusCard))
                }
            )
            .clipShape(RoundedRectangle(cornerRadius: Theme.radiusCard))
            .shadow(color: .black.opacity(0.15), radius: 2, x: 0, y: 2)
            .shadow(color: .black.opacity(0.20), radius: 6, x: 0, y: 4)
            .shadow(color: .black.opacity(0.15), radius: 12, x: 0, y: 8)
            // Hover: lift + deeper shadow
            .offset(y: isHovered ? -2 : 0)
            .shadow(color: isHovered ? .black.opacity(0.25) : .clear, radius: 12, x: 0, y: 8)
            .animation(.easeOut(duration: 0.15), value: isHovered)
    }
}

extension View {
    func glassCard(isHovered: Bool = false) -> some View {
        modifier(GlassCard(isHovered: isHovered))
    }
}

// MARK: - Ambient Gradient Card (Hero/Feature)

struct AmbientGradientCard: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                ZStack {
                    // Base card gradient
                    RoundedRectangle(cornerRadius: Theme.radiusCard)
                        .fill(Theme.gradientCard)

                    // Ambient teal mesh — bottom right
                    RadialGradient(
                        colors: [Theme.accentTeal.opacity(0.08), .clear],
                        center: .init(x: 0.8, y: 0.8),
                        startRadius: 0, endRadius: 200
                    )
                    .clipShape(RoundedRectangle(cornerRadius: Theme.radiusCard))

                    // Ambient purple mesh — top left
                    RadialGradient(
                        colors: [Theme.accentPurple.opacity(0.06), .clear],
                        center: .init(x: 0.2, y: 0.2),
                        startRadius: 0, endRadius: 150
                    )
                    .clipShape(RoundedRectangle(cornerRadius: Theme.radiusCard))

                    // Glass border
                    RoundedRectangle(cornerRadius: Theme.radiusCard)
                        .stroke(Theme.glassBorder, lineWidth: 1)

                    // Inner highlight
                    VStack {
                        LinearGradient(
                            colors: [.clear, Theme.glassHighlight, .clear],
                            startPoint: .leading, endPoint: .trailing
                        )
                        .frame(height: 1)
                        Spacer()
                    }
                    .clipShape(RoundedRectangle(cornerRadius: Theme.radiusCard))
                }
            )
            .clipShape(RoundedRectangle(cornerRadius: Theme.radiusCard))
            .shadow(color: .black.opacity(0.15), radius: 2, x: 0, y: 2)
            .shadow(color: .black.opacity(0.20), radius: 6, x: 0, y: 4)
            .shadow(color: .black.opacity(0.15), radius: 12, x: 0, y: 8)
    }
}

// MARK: - Custom Title Bar

struct NeoTitleBar: View {
    let onAbout: () -> Void
    @State private var isHoveringAbout = false
    @State private var isHoveringClose = false
    @State private var isHoveringMin = false
    @State private var isHoveringMax = false

    var body: some View {
        HStack(spacing: 0) {
            // App icon
            Group {
                if let iconImage = loadIcon() {
                    Image(nsImage: iconImage)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 18, height: 18)
                        .cornerRadius(4)
                } else {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Theme.accentTeal)
                        .frame(width: 18, height: 18)
                        .overlay(
                            Text("FQ").font(.system(size: 8, weight: .bold)).foregroundColor(.black)
                        )
                }
            }
            .padding(.trailing, 10)

            // App name in teal
            Text("ForceQUIT")
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(Theme.accentTeal)
                .padding(.trailing, 8)

            // Tagline in muted
            Text("Force Quit Utility")
                .font(.system(size: 12))
                .foregroundColor(Theme.textMuted)
                .lineLimit(1)

            Spacer()

            // About (i) — FLAT icon, no background
            Button(action: onAbout) {
                Image(systemName: "info.circle")
                    .font(.system(size: 14))
                    .foregroundColor(isHoveringAbout ? Theme.accentTeal : Theme.textMuted)
            }
            .buttonStyle(.plain)
            .onHover { isHoveringAbout = $0 }
            .help("About")
            .padding(.trailing, 10)

            // Window controls — circular 28px buttons
            HStack(spacing: 6) {
                // Minimize
                Button(action: { NSApp.keyWindow?.miniaturize(nil) }) {
                    Circle()
                        .fill(isHoveringMin ? Color.white.opacity(0.12) : Color.white.opacity(0.06))
                        .frame(width: 14, height: 14)
                        .overlay(
                            Text("\u{2500}")
                                .font(.system(size: 8, weight: .bold))
                                .foregroundColor(isHoveringMin ? Theme.textPrimary : Theme.textMuted)
                        )
                }
                .buttonStyle(.plain)
                .onHover { isHoveringMin = $0 }

                // Maximize
                Button(action: { NSApp.keyWindow?.zoom(nil) }) {
                    Circle()
                        .fill(isHoveringMax ? Color.white.opacity(0.12) : Color.white.opacity(0.06))
                        .frame(width: 14, height: 14)
                        .overlay(
                            Text("\u{25A1}")
                                .font(.system(size: 8, weight: .bold))
                                .foregroundColor(isHoveringMax ? Theme.textPrimary : Theme.textMuted)
                        )
                }
                .buttonStyle(.plain)
                .onHover { isHoveringMax = $0 }

                // Close
                Button(action: { NSApp.keyWindow?.close() }) {
                    Circle()
                        .fill(isHoveringClose ? Theme.error : Color.white.opacity(0.06))
                        .frame(width: 14, height: 14)
                        .overlay(
                            Text("\u{2715}")
                                .font(.system(size: 7, weight: .bold))
                                .foregroundColor(isHoveringClose ? .white : Theme.textMuted)
                        )
                }
                .buttonStyle(.plain)
                .onHover { isHoveringClose = $0 }
            }
        }
        .padding(.horizontal, 16)
        .frame(height: 42)
        .background(Theme.bgVoid.opacity(0.6))
    }

    private func loadIcon() -> NSImage? {
        if let url = Bundle.main.url(forResource: "icon", withExtension: "png"),
           let image = NSImage(contentsOf: url) { return image }
        for path in ["resources/icons/icon.png", "assets/icons/icon.png"] {
            if let image = NSImage(contentsOfFile: path) { return image }
        }
        return nil
    }
}

// MARK: - Status Bar (Footer)

struct StatusBar: View {
    let appCount: Int
    let isRefreshing: Bool

    var body: some View {
        HStack {
            // Left: status dot + text + pipe + count
            HStack(spacing: 8) {
                // Status dot with glow
                Circle()
                    .fill(Theme.success)
                    .frame(width: 8, height: 8)
                    .shadow(color: Theme.success, radius: 4)

                Text("Status: Ready")
                    .font(.system(size: 12))
                    .foregroundColor(Theme.textMuted)

                Text("|")
                    .font(.system(size: 12))
                    .foregroundColor(Theme.textDim)

                Text("\(appCount) app\(appCount != 1 ? "s" : "")")
                    .font(.system(size: 12))
                    .foregroundColor(Theme.textMuted)
            }

            Spacer()

            // Right: version ONLY in teal
            Text("v\(appVersion)")
                .font(.system(size: 12, weight: .medium, design: .monospaced))
                .foregroundColor(Theme.accentTeal)
        }
        .padding(.horizontal, 16)
        .frame(height: 28)
        .background(Theme.bgVoid)
        .overlay(
            VStack {
                Divider().background(Theme.borderSubtle)
                Spacer()
            }
        )
    }
}

// MARK: - About Modal

struct AboutModal: View {
    @Binding var isPresented: Bool
    @State private var isHoveringClose = false
    @State private var isHoveringGithub = false

    var body: some View {
        ZStack {
            // Dark overlay
            Color.black.opacity(0.85)
                .ignoresSafeArea()
                .onTapGesture { withAnimation(.easeOut(duration: 0.2)) { isPresented = false } }

            // Modal card
            VStack(spacing: 0) {
                // Close (X) button — top right
                HStack {
                    Spacer()
                    Button(action: { withAnimation(.easeOut(duration: 0.2)) { isPresented = false } }) {
                        ZStack {
                            Circle()
                                .fill(isHoveringClose ? Theme.error : Color.white.opacity(0.06))
                                .frame(width: 28, height: 28)
                            Text("\u{2715}")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(isHoveringClose ? .white : Theme.textMuted)
                        }
                    }
                    .buttonStyle(.plain)
                    .onHover { isHoveringClose = $0 }
                }
                .padding(.bottom, 4)

                // App icon
                Group {
                    if let iconImage = loadAboutIcon() {
                        Image(nsImage: iconImage)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 64, height: 64)
                            .cornerRadius(12)
                    } else {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(LinearGradient(
                                colors: [Theme.accentPurple, Theme.accentBlue],
                                startPoint: .topLeading, endPoint: .bottomTrailing
                            ))
                            .frame(width: 64, height: 64)
                            .overlay(
                                Text("FQ")
                                    .font(.system(size: 22, weight: .bold))
                                    .foregroundColor(.white)
                            )
                    }
                }
                .padding(.bottom, 16)

                // App name
                Text("FORCEQUIT")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(Theme.textHeading)
                    .tracking(2)
                    .padding(.bottom, 4)

                // Version in teal monospace
                Text("v\(appVersion)")
                    .font(.system(size: 14, weight: .medium, design: .monospaced))
                    .foregroundColor(Theme.accentTeal)
                    .padding(.bottom, 12)

                // Description
                Text(appDescription)
                    .font(.system(size: 14))
                    .foregroundColor(Theme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 12)

                // License & Author
                Text("MIT License | \(appAuthor)")
                    .font(.system(size: 13))
                    .foregroundColor(Theme.textMuted)
                    .padding(.bottom, 16)

                // GitHub pill badge — teal gradient with glow
                Button(action: openGitHub) {
                    HStack(spacing: 8) {
                        // GitHub icon
                        Image(systemName: "link")
                            .font(.system(size: 12, weight: .semibold))
                        Text("GitHub")
                            .font(.system(size: 14, weight: .semibold))
                    }
                    .foregroundColor(Theme.bgVoid)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(Theme.gradientButton)
                            .shadow(color: Theme.accentTealGlow, radius: isHoveringGithub ? 12 : 8)
                    )
                    .offset(y: isHoveringGithub ? -2 : 0)
                }
                .buttonStyle(.plain)
                .onHover { isHoveringGithub = $0 }
                .animation(.easeOut(duration: 0.15), value: isHoveringGithub)
                .padding(.bottom, 12)

                // Email
                Text(appEmail)
                    .font(.system(size: 12))
                    .foregroundColor(Theme.textMuted)
            }
            .padding(.horizontal, 40)
            .padding(.vertical, 32)
            .frame(width: 380)
            .background(
                ZStack {
                    // Modal gradient bg
                    RoundedRectangle(cornerRadius: 14)
                        .fill(LinearGradient(
                            colors: [Color(hex: 0x141518), Color(hex: 0x18191C)],
                            startPoint: .topLeading, endPoint: .bottomTrailing
                        ))

                    // Glass border
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.05), lineWidth: 1)

                    // Inner highlight
                    VStack {
                        LinearGradient(
                            colors: [.clear, Color.white.opacity(0.1), .clear],
                            startPoint: .leading, endPoint: .trailing
                        )
                        .frame(height: 1)
                        Spacer()
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            )
            .clipShape(RoundedRectangle(cornerRadius: 14))
            // Layered shadows — xl depth
            .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 4)
            .shadow(color: .black.opacity(0.15), radius: 8, x: 0, y: 8)
            .shadow(color: .black.opacity(0.20), radius: 16, x: 0, y: 16)
            .shadow(color: .black.opacity(0.25), radius: 32, x: 0, y: 32)
        }
        .transition(.opacity)
    }

    private func loadAboutIcon() -> NSImage? {
        if let url = Bundle.main.url(forResource: "icon", withExtension: "png"),
           let image = NSImage(contentsOf: url) { return image }
        for path in ["resources/icons/icon.png", "assets/icons/icon.png"] {
            if let image = NSImage(contentsOfFile: path) { return image }
        }
        return nil
    }

    private func openGitHub() {
        guard let url = URL(string: appGitHub) else { return }
        let scheme = url.scheme ?? ""
        if ["http", "https", "mailto"].contains(scheme) {
            NSWorkspace.shared.open(url)
        }
    }
}

// MARK: - Neo-Noir App Row (Glass Mini-Card)

struct NeoAppRow: View {
    let app: NSRunningApplication
    let onForceQuit: () -> Void
    @State private var isHovered = false
    @State private var isHoveringX = false

    var body: some View {
        HStack(spacing: 12) {
            // App icon
            if let icon = app.icon {
                Image(nsImage: icon)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 32, height: 32)
                    .cornerRadius(Theme.radiusSm)
            } else {
                RoundedRectangle(cornerRadius: Theme.radiusSm)
                    .fill(Theme.glassBg)
                    .frame(width: 32, height: 32)
                    .overlay(
                        Image(systemName: "app")
                            .foregroundColor(Theme.textMuted)
                    )
            }

            // App info
            VStack(alignment: .leading, spacing: 2) {
                Text(app.localizedName ?? "Unknown App")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Theme.textPrimary)

                if let bundleID = app.bundleIdentifier {
                    Text(bundleID)
                        .font(.system(size: 11))
                        .foregroundColor(Theme.textMuted)
                        .lineLimit(1)
                }
            }

            Spacer()

            // Force quit button — red X with hover glow
            Button(action: onForceQuit) {
                ZStack {
                    Circle()
                        .fill(isHoveringX ? Theme.error.opacity(0.15) : .clear)
                        .frame(width: 28, height: 28)
                    Image(systemName: "xmark.circle")
                        .font(.system(size: 16))
                        .foregroundColor(isHoveringX ? Theme.error : Theme.error.opacity(0.6))
                }
            }
            .buttonStyle(.plain)
            .onHover { isHoveringX = $0 }
            .help("Force quit this application")
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .glassCard(isHovered: isHovered)
        .onHover { isHovered = $0 }
        .animation(.easeOut(duration: 0.15), value: isHovered)
    }
}

// MARK: - Neo-Noir Primary Button

struct NeoPrimaryButton: View {
    let title: String
    let icon: String
    let action: () -> Void
    var isDestructive: Bool = false
    var isDisabled: Bool = false
    @State private var isHovered = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 12, weight: .semibold))
                Text(title)
                    .font(.system(size: 13, weight: .semibold))
            }
            .foregroundColor(isDestructive ? .white : Theme.bgVoid)
            .padding(.horizontal, 18)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: Theme.radiusMd)
                    .fill(isDestructive
                        ? LinearGradient(colors: [Theme.error, Theme.error.opacity(0.8)],
                                         startPoint: .topLeading, endPoint: .bottomTrailing)
                        : Theme.gradientButton
                    )
                    .shadow(color: isDestructive
                        ? Theme.error.opacity(isHovered ? 0.35 : 0.2)
                        : Theme.accentTealGlow.opacity(isHovered ? 1.0 : 0.6),
                        radius: isHovered ? 12 : 8)
            )
            .offset(y: isHovered ? -2 : 0)
            .opacity(isDisabled ? 0.4 : 1.0)
        }
        .buttonStyle(.plain)
        .disabled(isDisabled)
        .onHover { isHovered = $0 }
        .animation(.easeOut(duration: 0.15), value: isHovered)
    }
}

// MARK: - Main Content View

struct ContentView: View {
    @State private var runningApps: [NSRunningApplication] = []
    @State private var isRefreshing = false
    @State private var showingAlert = false
    @State private var alertMessage = ""
    @State private var showAbout = false

    var body: some View {
        ZStack {
            // Full background — gradient
            Theme.gradientBg
                .ignoresSafeArea()

            VStack(spacing: 0) {
                // Title bar
                NeoTitleBar(onAbout: {
                    withAnimation(.easeInOut(duration: 0.2)) { showAbout = true }
                })

                // Main content area
                VStack(spacing: 16) {
                    // Hero header card with ambient gradient mesh
                    VStack(spacing: 6) {
                        HStack {
                            Image(systemName: "bolt.fill")
                                .font(.system(size: 16))
                                .foregroundColor(Theme.accentTeal)
                            Text("ForceQUIT")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(Theme.textHeading)
                        }
                        Text("Elegant Force Quit Utility")
                            .font(.system(size: 13))
                            .foregroundColor(Theme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .modifier(AmbientGradientCard())

                    // Control panel
                    HStack(spacing: 12) {
                        NeoPrimaryButton(
                            title: "Refresh",
                            icon: "arrow.clockwise",
                            action: refreshApps,
                            isDisabled: isRefreshing
                        )

                        NeoPrimaryButton(
                            title: "Force Quit All",
                            icon: "xmark.circle.fill",
                            action: forceQuitAll,
                            isDestructive: true,
                            isDisabled: runningApps.isEmpty
                        )
                    }

                    // Running Applications List
                    ScrollView {
                        LazyVStack(spacing: 6) {
                            ForEach(runningApps, id: \.processIdentifier) { app in
                                NeoAppRow(app: app) {
                                    forceQuitApp(app)
                                }
                            }
                        }
                        .padding(.horizontal, 2)
                    }

                    if runningApps.isEmpty && !isRefreshing {
                        VStack(spacing: 8) {
                            Image(systemName: "app.dashed")
                                .font(.system(size: 28))
                                .foregroundColor(Theme.textDim)
                            Text("No applications found")
                                .font(.system(size: 14))
                                .foregroundColor(Theme.textMuted)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 30)
                    }

                    Spacer(minLength: 0)
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)

                // Status bar footer
                StatusBar(appCount: runningApps.count, isRefreshing: isRefreshing)
            }

            // About modal overlay
            if showAbout {
                AboutModal(isPresented: $showAbout)
                    .onExitCommand { showAbout = false }
            }
        }
        .frame(width: 480, height: 640)
        .onAppear {
            refreshApps()
        }
        .alert("ForceQUIT", isPresented: $showingAlert) {
            Button("OK") { }
        } message: {
            Text(alertMessage)
        }
    }

    // MARK: - Actions

    private func refreshApps() {
        isRefreshing = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            runningApps = NSWorkspace.shared.runningApplications
                .filter { app in
                    return app.activationPolicy == .regular &&
                           app.bundleIdentifier != Bundle.main.bundleIdentifier &&
                           !app.isHidden
                }
                .sorted { $0.localizedName ?? "" < $1.localizedName ?? "" }
            isRefreshing = false
        }
    }

    private func forceQuitApp(_ app: NSRunningApplication) {
        let appName = app.localizedName ?? "Unknown App"
        let success = app.forceTerminate()
        alertMessage = success
            ? "\(appName) was force quit successfully"
            : "Failed to force quit \(appName)"
        showingAlert = true
        if success { refreshApps() }
    }

    private func forceQuitAll() {
        var quitCount = 0
        var failCount = 0
        for app in runningApps {
            if app.forceTerminate() { quitCount += 1 } else { failCount += 1 }
        }
        alertMessage = "Force quit \(quitCount) applications"
        if failCount > 0 { alertMessage += ", failed to quit \(failCount)" }
        showingAlert = true
        refreshApps()
    }
}
