// GENERATED from tokens.json (brand tubhop, platform ios) by scripts/build.mjs. Flint Design System. Do not edit by hand.
// Colors: Flint.Colors (semantic, follows light/dark and Increase Contrast) and Flint.Palette (raw ramps).
// Layout: Flint.Space, Flint.Radius, Flint.Control, Flint.IconSize, Flint.Target.
// Type:   Flint.Typography + .flintText(_:). Needs the Open Sans static TTFs (and IBMPlexMono-Regular for codeSm) bundled in the app.
// Motion: Flint.Motion.animation(_:duration:reduceMotion:) returns nil when Reduce Motion is on.
import SwiftUI
#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

public enum Flint {
  /// Semantic colors. Each resolves to its light or dark value from the system appearance, and to
  /// its Increase Contrast value when that setting is on (iOS: Settings, Accessibility, Display &
  /// Text Size; macOS: Accessibility, Display, Increase contrast).
  public enum Colors {
    public static let surfacePage = dynamic(light: 0xfbfaf6, dark: 0x081620)
    public static let surfaceDefault = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let surfaceSubtle = dynamic(light: 0xebe6da, dark: 0x163243)
    public static let surfaceInverse = dynamic(light: 0x0d2230, dark: 0xfbfaf6)
    public static let surfaceCode = dynamic(light: 0x1e293b, dark: 0x081620)
    public static let textHeading = dynamic(light: 0x0d2230, dark: 0xfbfaf6)
    public static let textDefault = dynamic(light: 0x163243, dark: 0xeef3f6)
    public static let textMuted = dynamic(light: 0x2f4a5b, dark: 0xcde9ee, lightContrast: 0x1f4456, darkContrast: 0xdfeef2)
    public static let textPlaceholder = dynamic(light: 0x2f4a5b, dark: 0xcde9ee)
    public static let textLink = dynamic(light: 0x09454e, dark: 0xacedf6)
    public static let textInverse = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let textInverseMuted = dynamic(light: 0xcbd5e1, dark: 0x334155)
    public static let textOnCode = dynamic(light: 0xffffff, dark: 0xffffff)
    public static let actionPrimary = dynamic(light: 0x163243, dark: 0x75e0f0)
    public static let actionPrimaryHover = dynamic(light: 0x0d2230, dark: 0xacedf6)
    public static let actionPrimaryPressed = dynamic(light: 0x081620, dark: 0xd6f6fa)
    public static let actionOnPrimary = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let actionSecondary = dynamic(light: 0xff6b3d, dark: 0xff6b3d)
    public static let actionFocusRing = dynamic(light: 0xc22e00, dark: 0xff6b3d)
    public static let actionDanger = dynamic(light: 0x991b1b, dark: 0xfca5a5)
    public static let actionDangerHover = dynamic(light: 0x7f1d1d, dark: 0xfecaca)
    public static let actionDangerPressed = dynamic(light: 0x450a0a, dark: 0xfee2e2)
    public static let actionOnDanger = dynamic(light: 0xffffff, dark: 0x0d1117)
    public static let actionOnControl = dynamic(light: 0xffffff, dark: 0xffffff, darkContrast: 0x0d2230)
    public static let actionDisabled = dynamic(light: 0x64748b, dark: 0x7f9cab)
    public static let actionDisabledBg = dynamic(light: 0xf1f5f9, dark: 0x163243)
    public static let borderDefault = dynamic(light: 0xe2e8f0, dark: 0x2f4a5b, lightContrast: 0x64748b, darkContrast: 0x668797)
    public static let borderControl = dynamic(light: 0x64748b, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0xa9c3cf)
    public static let borderControlHover = dynamic(light: 0x475569, dark: 0xa9c3cf, lightContrast: 0x334155, darkContrast: 0xcde9ee)
    public static let borderStrong = dynamic(light: 0xcbd5e1, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0x7f9cab)
    public static let borderFocus = dynamic(light: 0xc22e00, dark: 0xff6b3d)
    public static let borderError = dynamic(light: 0xdc2626, dark: 0xf87171, lightContrast: 0xb91c1c)
    public static let borderDisabled = dynamic(light: 0xe2e8f0, dark: 0x2f4a5b)
    public static let feedbackSuccessSurface = dynamic(light: 0xf0fdf4, dark: 0x14532d)
    public static let feedbackSuccessBorder = dynamic(light: 0xbbf7d0, dark: 0x166534, lightContrast: 0x15803d, darkContrast: 0x4ade80)
    public static let feedbackSuccessSolid = dynamic(light: 0x166534, dark: 0x4ade80)
    public static let feedbackSuccessText = dynamic(light: 0x14532d, dark: 0xbbf7d0)
    public static let feedbackSuccessOnSolid = dynamic(light: 0xffffff, dark: 0x0d1117)
    public static let feedbackWarningSurface = dynamic(light: 0xfffbeb, dark: 0x451a03)
    public static let feedbackWarningBorder = dynamic(light: 0xfde68a, dark: 0x92400e, lightContrast: 0xb45309, darkContrast: 0xfbbf24)
    public static let feedbackWarningSolid = dynamic(light: 0x92400e, dark: 0xfbbf24)
    public static let feedbackWarningText = dynamic(light: 0x78350f, dark: 0xfde68a)
    public static let feedbackWarningOnSolid = dynamic(light: 0xffffff, dark: 0x0d1117)
    public static let feedbackErrorSurface = dynamic(light: 0xfef2f2, dark: 0x7f1d1d)
    public static let feedbackErrorBorder = dynamic(light: 0xfecaca, dark: 0x991b1b, lightContrast: 0xb91c1c, darkContrast: 0xf87171)
    public static let feedbackErrorSolid = dynamic(light: 0x991b1b, dark: 0xfca5a5)
    public static let feedbackErrorText = dynamic(light: 0x7f1d1d, dark: 0xfee2e2)
    public static let feedbackErrorOnSolid = dynamic(light: 0xffffff, dark: 0x0d1117)
    public static let feedbackInfoSurface = dynamic(light: 0xeff6ff, dark: 0x0d2b45)
    public static let feedbackInfoBorder = dynamic(light: 0xdbeafe, dark: 0x0d3b6e, lightContrast: 0x1550a0, darkContrast: 0x60a5fa)
    public static let feedbackInfoSolid = dynamic(light: 0x1550a0, dark: 0x93c5fd)
    public static let feedbackInfoText = dynamic(light: 0x0d3b6e, dark: 0x93c5fd)
    public static let feedbackInfoOnSolid = dynamic(light: 0xffffff, dark: 0x0d1117)
    public static let accentAaaSurface = dynamic(light: 0xede9fe, dark: 0x4c1d95)
    public static let accentAaaSolid = dynamic(light: 0x6d28d9, dark: 0xc4b5fd)
    public static let accentAaaText = dynamic(light: 0x5b21b6, dark: 0xddd6fe)
    public static let accentOnAaa = dynamic(light: 0xffffff, dark: 0x0d1117)
    public static let accentCyan = dynamic(light: 0x0c4a6e, dark: 0x7dd3fc)
    public static let selectedSurface = dynamic(light: 0xedfbfd, dark: 0x163243, lightContrast: 0x09454e, darkContrast: 0x75e0f0)
    public static let selectedText = dynamic(light: 0x09454e, dark: 0xacedf6, lightContrast: 0xffffff, darkContrast: 0x0d2230)
    public static let selectedMark = dynamic(light: 0x09454e, dark: 0xacedf6)
    public static let chart1 = dynamic(light: 0x0d3b6e, dark: 0x2767cc)
    public static let chart2 = dynamic(light: 0xd97706, dark: 0xfbbf24)
    public static let chart3 = dynamic(light: 0x6d28d9, dark: 0xa78bfa)
    public static let chart4 = dynamic(light: 0x0284c7, dark: 0xbae6fd)
    public static let chart5 = dynamic(light: 0xb91c1c, dark: 0xf87171)
    public static let overlayScrim = dynamic(light: 0x0f172a, lightOpacity: 0.5, dark: 0x000000, darkOpacity: 0.6)
  }

  #if canImport(UIKit) && !os(watchOS)
  /// Semantic colors as dynamic UIColors, for UIKit APIs (UINavigationBarAppearance, attributed strings).
  /// Each resolves to its light or dark value at draw time. In SwiftUI, use Flint.Colors.
  public enum UIColors {
    public static let surfacePage = dynamicPlatform(light: 0xfbfaf6, dark: 0x081620)
    public static let surfaceDefault = dynamicPlatform(light: 0xffffff, dark: 0x0d2230)
    public static let surfaceSubtle = dynamicPlatform(light: 0xebe6da, dark: 0x163243)
    public static let surfaceInverse = dynamicPlatform(light: 0x0d2230, dark: 0xfbfaf6)
    public static let surfaceCode = dynamicPlatform(light: 0x1e293b, dark: 0x081620)
    public static let textHeading = dynamicPlatform(light: 0x0d2230, dark: 0xfbfaf6)
    public static let textDefault = dynamicPlatform(light: 0x163243, dark: 0xeef3f6)
    public static let textMuted = dynamicPlatform(light: 0x2f4a5b, dark: 0xcde9ee, lightContrast: 0x1f4456, darkContrast: 0xdfeef2)
    public static let textPlaceholder = dynamicPlatform(light: 0x2f4a5b, dark: 0xcde9ee)
    public static let textLink = dynamicPlatform(light: 0x09454e, dark: 0xacedf6)
    public static let textInverse = dynamicPlatform(light: 0xffffff, dark: 0x0d2230)
    public static let textInverseMuted = dynamicPlatform(light: 0xcbd5e1, dark: 0x334155)
    public static let textOnCode = dynamicPlatform(light: 0xffffff, dark: 0xffffff)
    public static let actionPrimary = dynamicPlatform(light: 0x163243, dark: 0x75e0f0)
    public static let actionPrimaryHover = dynamicPlatform(light: 0x0d2230, dark: 0xacedf6)
    public static let actionPrimaryPressed = dynamicPlatform(light: 0x081620, dark: 0xd6f6fa)
    public static let actionOnPrimary = dynamicPlatform(light: 0xffffff, dark: 0x0d2230)
    public static let actionSecondary = dynamicPlatform(light: 0xff6b3d, dark: 0xff6b3d)
    public static let actionFocusRing = dynamicPlatform(light: 0xc22e00, dark: 0xff6b3d)
    public static let actionDanger = dynamicPlatform(light: 0x991b1b, dark: 0xfca5a5)
    public static let actionDangerHover = dynamicPlatform(light: 0x7f1d1d, dark: 0xfecaca)
    public static let actionDangerPressed = dynamicPlatform(light: 0x450a0a, dark: 0xfee2e2)
    public static let actionOnDanger = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let actionOnControl = dynamicPlatform(light: 0xffffff, dark: 0xffffff, darkContrast: 0x0d2230)
    public static let actionDisabled = dynamicPlatform(light: 0x64748b, dark: 0x7f9cab)
    public static let actionDisabledBg = dynamicPlatform(light: 0xf1f5f9, dark: 0x163243)
    public static let borderDefault = dynamicPlatform(light: 0xe2e8f0, dark: 0x2f4a5b, lightContrast: 0x64748b, darkContrast: 0x668797)
    public static let borderControl = dynamicPlatform(light: 0x64748b, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0xa9c3cf)
    public static let borderControlHover = dynamicPlatform(light: 0x475569, dark: 0xa9c3cf, lightContrast: 0x334155, darkContrast: 0xcde9ee)
    public static let borderStrong = dynamicPlatform(light: 0xcbd5e1, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0x7f9cab)
    public static let borderFocus = dynamicPlatform(light: 0xc22e00, dark: 0xff6b3d)
    public static let borderError = dynamicPlatform(light: 0xdc2626, dark: 0xf87171, lightContrast: 0xb91c1c)
    public static let borderDisabled = dynamicPlatform(light: 0xe2e8f0, dark: 0x2f4a5b)
    public static let feedbackSuccessSurface = dynamicPlatform(light: 0xf0fdf4, dark: 0x14532d)
    public static let feedbackSuccessBorder = dynamicPlatform(light: 0xbbf7d0, dark: 0x166534, lightContrast: 0x15803d, darkContrast: 0x4ade80)
    public static let feedbackSuccessSolid = dynamicPlatform(light: 0x166534, dark: 0x4ade80)
    public static let feedbackSuccessText = dynamicPlatform(light: 0x14532d, dark: 0xbbf7d0)
    public static let feedbackSuccessOnSolid = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let feedbackWarningSurface = dynamicPlatform(light: 0xfffbeb, dark: 0x451a03)
    public static let feedbackWarningBorder = dynamicPlatform(light: 0xfde68a, dark: 0x92400e, lightContrast: 0xb45309, darkContrast: 0xfbbf24)
    public static let feedbackWarningSolid = dynamicPlatform(light: 0x92400e, dark: 0xfbbf24)
    public static let feedbackWarningText = dynamicPlatform(light: 0x78350f, dark: 0xfde68a)
    public static let feedbackWarningOnSolid = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let feedbackErrorSurface = dynamicPlatform(light: 0xfef2f2, dark: 0x7f1d1d)
    public static let feedbackErrorBorder = dynamicPlatform(light: 0xfecaca, dark: 0x991b1b, lightContrast: 0xb91c1c, darkContrast: 0xf87171)
    public static let feedbackErrorSolid = dynamicPlatform(light: 0x991b1b, dark: 0xfca5a5)
    public static let feedbackErrorText = dynamicPlatform(light: 0x7f1d1d, dark: 0xfee2e2)
    public static let feedbackErrorOnSolid = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let feedbackInfoSurface = dynamicPlatform(light: 0xeff6ff, dark: 0x0d2b45)
    public static let feedbackInfoBorder = dynamicPlatform(light: 0xdbeafe, dark: 0x0d3b6e, lightContrast: 0x1550a0, darkContrast: 0x60a5fa)
    public static let feedbackInfoSolid = dynamicPlatform(light: 0x1550a0, dark: 0x93c5fd)
    public static let feedbackInfoText = dynamicPlatform(light: 0x0d3b6e, dark: 0x93c5fd)
    public static let feedbackInfoOnSolid = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let accentAaaSurface = dynamicPlatform(light: 0xede9fe, dark: 0x4c1d95)
    public static let accentAaaSolid = dynamicPlatform(light: 0x6d28d9, dark: 0xc4b5fd)
    public static let accentAaaText = dynamicPlatform(light: 0x5b21b6, dark: 0xddd6fe)
    public static let accentOnAaa = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let accentCyan = dynamicPlatform(light: 0x0c4a6e, dark: 0x7dd3fc)
    public static let selectedSurface = dynamicPlatform(light: 0xedfbfd, dark: 0x163243, lightContrast: 0x09454e, darkContrast: 0x75e0f0)
    public static let selectedText = dynamicPlatform(light: 0x09454e, dark: 0xacedf6, lightContrast: 0xffffff, darkContrast: 0x0d2230)
    public static let selectedMark = dynamicPlatform(light: 0x09454e, dark: 0xacedf6)
    public static let chart1 = dynamicPlatform(light: 0x0d3b6e, dark: 0x2767cc)
    public static let chart2 = dynamicPlatform(light: 0xd97706, dark: 0xfbbf24)
    public static let chart3 = dynamicPlatform(light: 0x6d28d9, dark: 0xa78bfa)
    public static let chart4 = dynamicPlatform(light: 0x0284c7, dark: 0xbae6fd)
    public static let chart5 = dynamicPlatform(light: 0xb91c1c, dark: 0xf87171)
    public static let overlayScrim = dynamicPlatform(light: 0x0f172a, lightOpacity: 0.5, dark: 0x000000, darkOpacity: 0.6)
  }
  #elseif canImport(AppKit)
  /// Semantic colors as dynamic NSColors, for AppKit APIs. In SwiftUI, use Flint.Colors.
  public enum NSColors {
    public static let surfacePage = dynamicPlatform(light: 0xfbfaf6, dark: 0x081620)
    public static let surfaceDefault = dynamicPlatform(light: 0xffffff, dark: 0x0d2230)
    public static let surfaceSubtle = dynamicPlatform(light: 0xebe6da, dark: 0x163243)
    public static let surfaceInverse = dynamicPlatform(light: 0x0d2230, dark: 0xfbfaf6)
    public static let surfaceCode = dynamicPlatform(light: 0x1e293b, dark: 0x081620)
    public static let textHeading = dynamicPlatform(light: 0x0d2230, dark: 0xfbfaf6)
    public static let textDefault = dynamicPlatform(light: 0x163243, dark: 0xeef3f6)
    public static let textMuted = dynamicPlatform(light: 0x2f4a5b, dark: 0xcde9ee, lightContrast: 0x1f4456, darkContrast: 0xdfeef2)
    public static let textPlaceholder = dynamicPlatform(light: 0x2f4a5b, dark: 0xcde9ee)
    public static let textLink = dynamicPlatform(light: 0x09454e, dark: 0xacedf6)
    public static let textInverse = dynamicPlatform(light: 0xffffff, dark: 0x0d2230)
    public static let textInverseMuted = dynamicPlatform(light: 0xcbd5e1, dark: 0x334155)
    public static let textOnCode = dynamicPlatform(light: 0xffffff, dark: 0xffffff)
    public static let actionPrimary = dynamicPlatform(light: 0x163243, dark: 0x75e0f0)
    public static let actionPrimaryHover = dynamicPlatform(light: 0x0d2230, dark: 0xacedf6)
    public static let actionPrimaryPressed = dynamicPlatform(light: 0x081620, dark: 0xd6f6fa)
    public static let actionOnPrimary = dynamicPlatform(light: 0xffffff, dark: 0x0d2230)
    public static let actionSecondary = dynamicPlatform(light: 0xff6b3d, dark: 0xff6b3d)
    public static let actionFocusRing = dynamicPlatform(light: 0xc22e00, dark: 0xff6b3d)
    public static let actionDanger = dynamicPlatform(light: 0x991b1b, dark: 0xfca5a5)
    public static let actionDangerHover = dynamicPlatform(light: 0x7f1d1d, dark: 0xfecaca)
    public static let actionDangerPressed = dynamicPlatform(light: 0x450a0a, dark: 0xfee2e2)
    public static let actionOnDanger = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let actionOnControl = dynamicPlatform(light: 0xffffff, dark: 0xffffff, darkContrast: 0x0d2230)
    public static let actionDisabled = dynamicPlatform(light: 0x64748b, dark: 0x7f9cab)
    public static let actionDisabledBg = dynamicPlatform(light: 0xf1f5f9, dark: 0x163243)
    public static let borderDefault = dynamicPlatform(light: 0xe2e8f0, dark: 0x2f4a5b, lightContrast: 0x64748b, darkContrast: 0x668797)
    public static let borderControl = dynamicPlatform(light: 0x64748b, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0xa9c3cf)
    public static let borderControlHover = dynamicPlatform(light: 0x475569, dark: 0xa9c3cf, lightContrast: 0x334155, darkContrast: 0xcde9ee)
    public static let borderStrong = dynamicPlatform(light: 0xcbd5e1, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0x7f9cab)
    public static let borderFocus = dynamicPlatform(light: 0xc22e00, dark: 0xff6b3d)
    public static let borderError = dynamicPlatform(light: 0xdc2626, dark: 0xf87171, lightContrast: 0xb91c1c)
    public static let borderDisabled = dynamicPlatform(light: 0xe2e8f0, dark: 0x2f4a5b)
    public static let feedbackSuccessSurface = dynamicPlatform(light: 0xf0fdf4, dark: 0x14532d)
    public static let feedbackSuccessBorder = dynamicPlatform(light: 0xbbf7d0, dark: 0x166534, lightContrast: 0x15803d, darkContrast: 0x4ade80)
    public static let feedbackSuccessSolid = dynamicPlatform(light: 0x166534, dark: 0x4ade80)
    public static let feedbackSuccessText = dynamicPlatform(light: 0x14532d, dark: 0xbbf7d0)
    public static let feedbackSuccessOnSolid = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let feedbackWarningSurface = dynamicPlatform(light: 0xfffbeb, dark: 0x451a03)
    public static let feedbackWarningBorder = dynamicPlatform(light: 0xfde68a, dark: 0x92400e, lightContrast: 0xb45309, darkContrast: 0xfbbf24)
    public static let feedbackWarningSolid = dynamicPlatform(light: 0x92400e, dark: 0xfbbf24)
    public static let feedbackWarningText = dynamicPlatform(light: 0x78350f, dark: 0xfde68a)
    public static let feedbackWarningOnSolid = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let feedbackErrorSurface = dynamicPlatform(light: 0xfef2f2, dark: 0x7f1d1d)
    public static let feedbackErrorBorder = dynamicPlatform(light: 0xfecaca, dark: 0x991b1b, lightContrast: 0xb91c1c, darkContrast: 0xf87171)
    public static let feedbackErrorSolid = dynamicPlatform(light: 0x991b1b, dark: 0xfca5a5)
    public static let feedbackErrorText = dynamicPlatform(light: 0x7f1d1d, dark: 0xfee2e2)
    public static let feedbackErrorOnSolid = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let feedbackInfoSurface = dynamicPlatform(light: 0xeff6ff, dark: 0x0d2b45)
    public static let feedbackInfoBorder = dynamicPlatform(light: 0xdbeafe, dark: 0x0d3b6e, lightContrast: 0x1550a0, darkContrast: 0x60a5fa)
    public static let feedbackInfoSolid = dynamicPlatform(light: 0x1550a0, dark: 0x93c5fd)
    public static let feedbackInfoText = dynamicPlatform(light: 0x0d3b6e, dark: 0x93c5fd)
    public static let feedbackInfoOnSolid = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let accentAaaSurface = dynamicPlatform(light: 0xede9fe, dark: 0x4c1d95)
    public static let accentAaaSolid = dynamicPlatform(light: 0x6d28d9, dark: 0xc4b5fd)
    public static let accentAaaText = dynamicPlatform(light: 0x5b21b6, dark: 0xddd6fe)
    public static let accentOnAaa = dynamicPlatform(light: 0xffffff, dark: 0x0d1117)
    public static let accentCyan = dynamicPlatform(light: 0x0c4a6e, dark: 0x7dd3fc)
    public static let selectedSurface = dynamicPlatform(light: 0xedfbfd, dark: 0x163243, lightContrast: 0x09454e, darkContrast: 0x75e0f0)
    public static let selectedText = dynamicPlatform(light: 0x09454e, dark: 0xacedf6, lightContrast: 0xffffff, darkContrast: 0x0d2230)
    public static let selectedMark = dynamicPlatform(light: 0x09454e, dark: 0xacedf6)
    public static let chart1 = dynamicPlatform(light: 0x0d3b6e, dark: 0x2767cc)
    public static let chart2 = dynamicPlatform(light: 0xd97706, dark: 0xfbbf24)
    public static let chart3 = dynamicPlatform(light: 0x6d28d9, dark: 0xa78bfa)
    public static let chart4 = dynamicPlatform(light: 0x0284c7, dark: 0xbae6fd)
    public static let chart5 = dynamicPlatform(light: 0xb91c1c, dark: 0xf87171)
    public static let overlayScrim = dynamicPlatform(light: 0x0f172a, lightOpacity: 0.5, dark: 0x000000, darkOpacity: 0.6)
  }
  #endif

  /// Raw color ramps. Prefer Flint.Colors in UI; these values do not change between modes.
  public enum Palette {
    public static let blue50 = Color(flintHex: 0xeff6ff)
    public static let blue100 = Color(flintHex: 0xdbeafe)
    public static let blue200 = Color(flintHex: 0xbfdbfe)
    public static let blue300 = Color(flintHex: 0x93c5fd)
    public static let blue400 = Color(flintHex: 0x60a5fa)
    public static let blue500 = Color(flintHex: 0x2767cc)
    public static let blue600 = Color(flintHex: 0x1a5fa8)
    public static let blue700 = Color(flintHex: 0x1550a0)
    public static let blue800 = Color(flintHex: 0x0d3b6e)
    public static let blue900 = Color(flintHex: 0x0d2b45)
    public static let sky50 = Color(flintHex: 0xf0f9ff)
    public static let sky100 = Color(flintHex: 0xe0f2fe)
    public static let sky200 = Color(flintHex: 0xbae6fd)
    public static let sky300 = Color(flintHex: 0x7dd3fc)
    public static let sky400 = Color(flintHex: 0x38bdf8)
    public static let sky500 = Color(flintHex: 0x0ea5e9)
    public static let sky600 = Color(flintHex: 0x0284c7)
    public static let sky700 = Color(flintHex: 0x0369a1)
    public static let sky800 = Color(flintHex: 0x075985)
    public static let sky900 = Color(flintHex: 0x0c4a6e)
    public static let gray50 = Color(flintHex: 0xf8fafc)
    public static let gray100 = Color(flintHex: 0xf1f5f9)
    public static let gray200 = Color(flintHex: 0xe2e8f0)
    public static let gray300 = Color(flintHex: 0xcbd5e1)
    public static let gray350 = Color(flintHex: 0x9fadc1)
    public static let gray400 = Color(flintHex: 0x94a3b8)
    public static let gray450 = Color(flintHex: 0x8492a6)
    public static let gray500 = Color(flintHex: 0x64748b)
    public static let gray550 = Color(flintHex: 0x5f6f84)
    public static let gray600 = Color(flintHex: 0x475569)
    public static let gray700 = Color(flintHex: 0x334155)
    public static let gray750 = Color(flintHex: 0x293548)
    public static let gray800 = Color(flintHex: 0x1e293b)
    public static let gray900 = Color(flintHex: 0x0f172a)
    public static let ink50 = Color(flintHex: 0xf0f6fc)
    public static let ink100 = Color(flintHex: 0xc9d1d9)
    public static let ink150 = Color(flintHex: 0xbcc5ce)
    public static let ink200 = Color(flintHex: 0xaeb8c2)
    public static let ink300 = Color(flintHex: 0x9aa4af)
    public static let ink400 = Color(flintHex: 0x828b95)
    public static let ink500 = Color(flintHex: 0x6e7681)
    public static let ink600 = Color(flintHex: 0x545d68)
    public static let ink700 = Color(flintHex: 0x21262d)
    public static let ink800 = Color(flintHex: 0x161b22)
    public static let ink900 = Color(flintHex: 0x0d1117)
    public static let ink950 = Color(flintHex: 0x010409)
    public static let green50 = Color(flintHex: 0xf0fdf4)
    public static let green100 = Color(flintHex: 0xdcfce7)
    public static let green200 = Color(flintHex: 0xbbf7d0)
    public static let green300 = Color(flintHex: 0x86efac)
    public static let green400 = Color(flintHex: 0x4ade80)
    public static let green500 = Color(flintHex: 0x22c55e)
    public static let green600 = Color(flintHex: 0x16a34a)
    public static let green700 = Color(flintHex: 0x15803d)
    public static let green800 = Color(flintHex: 0x166534)
    public static let green900 = Color(flintHex: 0x14532d)
    public static let amber50 = Color(flintHex: 0xfffbeb)
    public static let amber100 = Color(flintHex: 0xfef3c7)
    public static let amber200 = Color(flintHex: 0xfde68a)
    public static let amber300 = Color(flintHex: 0xfcd34d)
    public static let amber400 = Color(flintHex: 0xfbbf24)
    public static let amber500 = Color(flintHex: 0xf59e0b)
    public static let amber600 = Color(flintHex: 0xd97706)
    public static let amber700 = Color(flintHex: 0xb45309)
    public static let amber800 = Color(flintHex: 0x92400e)
    public static let amber900 = Color(flintHex: 0x78350f)
    public static let amber950 = Color(flintHex: 0x451a03)
    public static let red50 = Color(flintHex: 0xfef2f2)
    public static let red100 = Color(flintHex: 0xfee2e2)
    public static let red200 = Color(flintHex: 0xfecaca)
    public static let red300 = Color(flintHex: 0xfca5a5)
    public static let red400 = Color(flintHex: 0xf87171)
    public static let red500 = Color(flintHex: 0xef4444)
    public static let red600 = Color(flintHex: 0xdc2626)
    public static let red700 = Color(flintHex: 0xb91c1c)
    public static let red800 = Color(flintHex: 0x991b1b)
    public static let red900 = Color(flintHex: 0x7f1d1d)
    public static let red950 = Color(flintHex: 0x450a0a)
    public static let violet50 = Color(flintHex: 0xf5f3ff)
    public static let violet100 = Color(flintHex: 0xede9fe)
    public static let violet200 = Color(flintHex: 0xddd6fe)
    public static let violet300 = Color(flintHex: 0xc4b5fd)
    public static let violet400 = Color(flintHex: 0xa78bfa)
    public static let violet500 = Color(flintHex: 0x8b5cf6)
    public static let violet600 = Color(flintHex: 0x7c3aed)
    public static let violet700 = Color(flintHex: 0x6d28d9)
    public static let violet800 = Color(flintHex: 0x5b21b6)
    public static let violet900 = Color(flintHex: 0x4c1d95)
    public static let white = Color(flintHex: 0xffffff)
    public static let black = Color(flintHex: 0x0a0f1a)
    public static let deep50 = Color(flintHex: 0xeef3f6)
    public static let deep75 = Color(flintHex: 0xdfeef2)
    public static let deep100 = Color(flintHex: 0xcde9ee)
    public static let deep200 = Color(flintHex: 0xa9c3cf)
    public static let deep300 = Color(flintHex: 0x7f9cab)
    public static let deep400 = Color(flintHex: 0x668797)
    public static let deep500 = Color(flintHex: 0x4a5f6b)
    public static let deep600 = Color(flintHex: 0x2f4a5b)
    public static let deep700 = Color(flintHex: 0x1f4456)
    public static let deep800 = Color(flintHex: 0x163243)
    public static let deep900 = Color(flintHex: 0x0d2230)
    public static let deep950 = Color(flintHex: 0x081620)
    public static let teal50 = Color(flintHex: 0xedfbfd)
    public static let teal100 = Color(flintHex: 0xd6f6fa)
    public static let teal200 = Color(flintHex: 0xacedf6)
    public static let teal300 = Color(flintHex: 0x75e0f0)
    public static let teal400 = Color(flintHex: 0x3ed4ea)
    public static let teal500 = Color(flintHex: 0x14a3b8)
    public static let teal600 = Color(flintHex: 0x118c9e)
    public static let teal700 = Color(flintHex: 0x0f7a8a)
    public static let teal800 = Color(flintHex: 0x0c5e6a)
    public static let teal900 = Color(flintHex: 0x09454e)
    public static let teal950 = Color(flintHex: 0x062d33)
    public static let heat50 = Color(flintHex: 0xffefeb)
    public static let heat100 = Color(flintHex: 0xffdcd1)
    public static let heat200 = Color(flintHex: 0xffb9a3)
    public static let heat300 = Color(flintHex: 0xff8a66)
    public static let heat400 = Color(flintHex: 0xff6b3d)
    public static let heat500 = Color(flintHex: 0xf04e17)
    public static let heat600 = Color(flintHex: 0xc22e00)
    public static let heat700 = Color(flintHex: 0x992400)
    public static let heat800 = Color(flintHex: 0x751c00)
    public static let heat900 = Color(flintHex: 0x571500)
    public static let heat950 = Color(flintHex: 0x380d00)
    public static let foam50 = Color(flintHex: 0xfbfaf6)
    public static let foam100 = Color(flintHex: 0xf6f3ec)
    public static let foam200 = Color(flintHex: 0xebe6da)
    public static let foam300 = Color(flintHex: 0xd9d1bf)
  }

  /// Component tokens (ASDS-39): the decisions buttons, inputs, checkboxes and focus rings share
  /// across MUI, shadcn and SwiftUI. Colors follow the system appearance like Flint.Colors.
  public enum Component {
    public static let linkFg = dynamic(light: 0x09454e, dark: 0xacedf6)
    public static let cardBg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let cardBorder = dynamic(light: 0xe2e8f0, dark: 0x2f4a5b, lightContrast: 0x64748b, darkContrast: 0x668797)
    public static let cardBorderInteractive = dynamic(light: 0x64748b, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0xa9c3cf)
    public static let cardBorderInteractiveHover = dynamic(light: 0x475569, dark: 0xa9c3cf, lightContrast: 0x334155, darkContrast: 0xcde9ee)
    public static let cardRadius: CGFloat = 12
    public static let buttonRadius: CGFloat = 8
    public static let buttonHeight: CGFloat = 44
    public static let buttonHeightSm: CGFloat = 32
    public static let buttonPrimaryBg = dynamic(light: 0x163243, dark: 0x75e0f0)
    public static let buttonPrimaryBgHover = dynamic(light: 0x0d2230, dark: 0xacedf6)
    public static let buttonPrimaryBgPressed = dynamic(light: 0x081620, dark: 0xd6f6fa)
    public static let buttonPrimaryFg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let buttonSecondaryBg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let buttonSecondaryBgHover = dynamic(light: 0xebe6da, dark: 0x163243)
    public static let buttonSecondaryFg = dynamic(light: 0x163243, dark: 0x75e0f0)
    public static let buttonSecondaryBorder = dynamic(light: 0x64748b, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0xa9c3cf)
    public static let buttonDangerBg = dynamic(light: 0x991b1b, dark: 0xfca5a5)
    public static let buttonDangerBgHover = dynamic(light: 0x7f1d1d, dark: 0xfecaca)
    public static let buttonDangerBgPressed = dynamic(light: 0x450a0a, dark: 0xfee2e2)
    public static let buttonDangerFg = dynamic(light: 0xffffff, dark: 0x0d1117)
    public static let buttonTextBgHover = dynamic(light: 0xebe6da, dark: 0x163243)
    public static let buttonTextFg = dynamic(light: 0x09454e, dark: 0xacedf6)
    public static let buttonDisabledBg = dynamic(light: 0xf1f5f9, dark: 0x163243)
    public static let buttonDisabledFg = dynamic(light: 0x64748b, dark: 0x7f9cab)
    public static let buttonDisabledBorder = dynamic(light: 0xe2e8f0, dark: 0x2f4a5b)
    public static let fieldLabelFg = dynamic(light: 0x0d2230, dark: 0xfbfaf6)
    public static let fieldHelperFg = dynamic(light: 0x2f4a5b, dark: 0xcde9ee, lightContrast: 0x1f4456, darkContrast: 0xdfeef2)
    public static let fieldErrorFg = dynamic(light: 0x7f1d1d, dark: 0xfee2e2)
    public static let inputRadius: CGFloat = 8
    public static let inputHeight: CGFloat = 44
    public static let inputBg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let inputBgReadOnly = dynamic(light: 0xebe6da, dark: 0x163243)
    public static let inputFg = dynamic(light: 0x163243, dark: 0xeef3f6)
    public static let inputPlaceholder = dynamic(light: 0x2f4a5b, dark: 0xcde9ee)
    public static let inputBorder = dynamic(light: 0x64748b, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0xa9c3cf)
    public static let inputBorderHover = dynamic(light: 0x475569, dark: 0xa9c3cf, lightContrast: 0x334155, darkContrast: 0xcde9ee)
    public static let inputBorderFocus = dynamic(light: 0xc22e00, dark: 0xff6b3d)
    public static let inputBorderError = dynamic(light: 0xdc2626, dark: 0xf87171, lightContrast: 0xb91c1c)
    public static let checkboxSize: CGFloat = 24
    public static let checkboxRadius: CGFloat = 4
    public static let checkboxBorder = dynamic(light: 0x64748b, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0xa9c3cf)
    public static let checkboxBorderHover = dynamic(light: 0x475569, dark: 0xa9c3cf, lightContrast: 0x334155, darkContrast: 0xcde9ee)
    public static let checkboxBorderError = dynamic(light: 0xdc2626, dark: 0xf87171, lightContrast: 0xb91c1c)
    public static let checkboxCheckedBg = dynamic(light: 0x163243, dark: 0x75e0f0)
    public static let checkboxCheckedFg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let checkboxDisabled = dynamic(light: 0x64748b, dark: 0x7f9cab)
    public static let checkboxDisabledBg = dynamic(light: 0xf1f5f9, dark: 0x163243)
    public static let radioSize: CGFloat = 24
    public static let radioBorder = dynamic(light: 0x64748b, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0xa9c3cf)
    public static let radioBorderHover = dynamic(light: 0x475569, dark: 0xa9c3cf, lightContrast: 0x334155, darkContrast: 0xcde9ee)
    public static let radioBorderError = dynamic(light: 0xdc2626, dark: 0xf87171, lightContrast: 0xb91c1c)
    public static let radioCheckedBg = dynamic(light: 0x163243, dark: 0x75e0f0)
    public static let radioCheckedFg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let radioDisabled = dynamic(light: 0x64748b, dark: 0x7f9cab)
    public static let radioDisabledBg = dynamic(light: 0xf1f5f9, dark: 0x163243)
    public static let switchTrack = dynamic(light: 0x64748b, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0xa9c3cf)
    public static let switchTrackChecked = dynamic(light: 0x163243, dark: 0x75e0f0)
    public static let switchTrackDisabled = dynamic(light: 0xf1f5f9, dark: 0x163243)
    public static let switchThumb = dynamic(light: 0xffffff, dark: 0xffffff, darkContrast: 0x0d2230)
    public static let switchThumbChecked = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let switchThumbDisabled = dynamic(light: 0x64748b, dark: 0x7f9cab)
    public static let selectRadius: CGFloat = 8
    public static let selectHeight: CGFloat = 44
    public static let selectBg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let selectFg = dynamic(light: 0x163243, dark: 0xeef3f6)
    public static let selectPlaceholder = dynamic(light: 0x2f4a5b, dark: 0xcde9ee)
    public static let selectIcon = dynamic(light: 0x2f4a5b, dark: 0xcde9ee, lightContrast: 0x1f4456, darkContrast: 0xdfeef2)
    public static let selectBorder = dynamic(light: 0x64748b, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0xa9c3cf)
    public static let selectBorderHover = dynamic(light: 0x475569, dark: 0xa9c3cf, lightContrast: 0x334155, darkContrast: 0xcde9ee)
    public static let selectBorderFocus = dynamic(light: 0xc22e00, dark: 0xff6b3d)
    public static let selectBorderError = dynamic(light: 0xdc2626, dark: 0xf87171, lightContrast: 0xb91c1c)
    public static let selectMenuRadius: CGFloat = 8
    public static let chipRadius: CGFloat = 9999
    public static let chipFontWeight: CGFloat = 600
    public static let chipNeutralBg = dynamic(light: 0xebe6da, dark: 0x163243)
    public static let chipNeutralFg = dynamic(light: 0x163243, dark: 0xeef3f6)
    public static let chipNeutralBorder = dynamic(light: 0x64748b, dark: 0x668797, lightContrast: 0x475569, darkContrast: 0xa9c3cf)
    public static let chipSuccessBg = dynamic(light: 0xf0fdf4, dark: 0x14532d)
    public static let chipSuccessFg = dynamic(light: 0x14532d, dark: 0xbbf7d0)
    public static let chipSuccessBorder = dynamic(light: 0x166534, dark: 0x4ade80)
    public static let chipWarningBg = dynamic(light: 0xfffbeb, dark: 0x451a03)
    public static let chipWarningFg = dynamic(light: 0x78350f, dark: 0xfde68a)
    public static let chipWarningBorder = dynamic(light: 0x92400e, dark: 0xfbbf24)
    public static let chipErrorBg = dynamic(light: 0xfef2f2, dark: 0x7f1d1d)
    public static let chipErrorFg = dynamic(light: 0x7f1d1d, dark: 0xfee2e2)
    public static let chipErrorBorder = dynamic(light: 0x991b1b, dark: 0xfca5a5)
    public static let chipInfoBg = dynamic(light: 0xeff6ff, dark: 0x0d2b45)
    public static let chipInfoFg = dynamic(light: 0x0d3b6e, dark: 0x93c5fd)
    public static let chipInfoBorder = dynamic(light: 0x1550a0, dark: 0x93c5fd)
    public static let badgeRadius: CGFloat = 9999
    public static let badgeFontWeight: CGFloat = 600
    public static let badgeFontSize: CGFloat = 12
    public static let badgeNeutralBg = dynamic(light: 0xebe6da, dark: 0x163243)
    public static let badgeNeutralFg = dynamic(light: 0x163243, dark: 0xeef3f6)
    public static let badgeSuccessBg = dynamic(light: 0xf0fdf4, dark: 0x14532d)
    public static let badgeSuccessFg = dynamic(light: 0x14532d, dark: 0xbbf7d0)
    public static let badgeWarningBg = dynamic(light: 0xfffbeb, dark: 0x451a03)
    public static let badgeWarningFg = dynamic(light: 0x78350f, dark: 0xfde68a)
    public static let badgeErrorBg = dynamic(light: 0xfef2f2, dark: 0x7f1d1d)
    public static let badgeErrorFg = dynamic(light: 0x7f1d1d, dark: 0xfee2e2)
    public static let badgeInfoBg = dynamic(light: 0xeff6ff, dark: 0x0d2b45)
    public static let badgeInfoFg = dynamic(light: 0x0d3b6e, dark: 0x93c5fd)
    public static let skipLinkBg = dynamic(light: 0x163243, dark: 0x75e0f0)
    public static let skipLinkFg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let skipLinkRadius: CGFloat = 8
    public static let iconSm: CGFloat = 16
    public static let iconMd: CGFloat = 20
    public static let iconLg: CGFloat = 24
    public static let iconFg = dynamic(light: 0x163243, dark: 0xeef3f6)
    public static let iconFgMuted = dynamic(light: 0x2f4a5b, dark: 0xcde9ee, lightContrast: 0x1f4456, darkContrast: 0xdfeef2)
    public static let dialogBg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let dialogFg = dynamic(light: 0x163243, dark: 0xeef3f6)
    public static let dialogTitleFg = dynamic(light: 0x0d2230, dark: 0xfbfaf6)
    public static let dialogBorder = dynamic(light: 0xe2e8f0, dark: 0x2f4a5b, lightContrast: 0x64748b, darkContrast: 0x668797)
    public static let dialogRadius: CGFloat = 16
    public static let tabsFg = dynamic(light: 0x2f4a5b, dark: 0xcde9ee, lightContrast: 0x1f4456, darkContrast: 0xdfeef2)
    public static let tabsFgHover = dynamic(light: 0x0d2230, dark: 0xfbfaf6)
    public static let tabsFgSelected = dynamic(light: 0x09454e, dark: 0xacedf6)
    public static let tabsIndicator = dynamic(light: 0x163243, dark: 0x75e0f0)
    public static let tabsBorder = dynamic(light: 0xe2e8f0, dark: 0x2f4a5b, lightContrast: 0x64748b, darkContrast: 0x668797)
    public static let tabsBgHover = dynamic(light: 0xebe6da, dark: 0x163243)
    public static let menuBg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let menuFg = dynamic(light: 0x163243, dark: 0xeef3f6)
    public static let menuBorder = dynamic(light: 0xe2e8f0, dark: 0x2f4a5b, lightContrast: 0x64748b, darkContrast: 0x668797)
    public static let menuItemBgHover = dynamic(light: 0xebe6da, dark: 0x163243)
    public static let menuItemFgDanger = dynamic(light: 0x7f1d1d, dark: 0xfee2e2)
    public static let menuRadius: CGFloat = 8
    public static let tooltipBg = dynamic(light: 0x0d2230, dark: 0xfbfaf6)
    public static let tooltipFg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let tooltipRadius: CGFloat = 8
    public static let toastBg = dynamic(light: 0x0d2230, dark: 0xfbfaf6)
    public static let toastFg = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let toastFgMuted = dynamic(light: 0xcbd5e1, dark: 0x334155)
    public static let toastFocusRing = dynamic(light: 0xffffff, dark: 0x0d2230)
    public static let toastRadius: CGFloat = 12
    public static let focusRingColor = dynamic(light: 0xc22e00, dark: 0xff6b3d)
    public static let focusRingWidth: CGFloat = 2
    public static let focusRingOffset: CGFloat = 2
  }

  public enum Space {
    public static let s0: CGFloat = 0
    public static let s2: CGFloat = 2
    public static let s4: CGFloat = 4
    public static let s8: CGFloat = 8
    public static let s12: CGFloat = 12
    public static let s16: CGFloat = 16
    public static let s24: CGFloat = 24
    public static let s32: CGFloat = 32
    public static let s40: CGFloat = 40
    public static let s48: CGFloat = 48
    public static let s64: CGFloat = 64
  }

  public enum Radius {
    public static let xs: CGFloat = 4
    public static let sm: CGFloat = 8
    public static let md: CGFloat = 12
    public static let lg: CGFloat = 16
    public static let pill: CGFloat = 9999
    public static let control: CGFloat = 8
    public static let card: CGFloat = 12
    public static let cardLg: CGFloat = 16
  }

  /// Control heights.
  public enum Control {
    public static let sm: CGFloat = 32
    public static let md: CGFloat = 44
  }

  public enum IconSize {
    public static let sm: CGFloat = 16
    public static let md: CGFloat = 20
    public static let lg: CGFloat = 24
  }

  public enum Target {
    /// Smallest hit target on this platform: targetMin from platforms/ios.json (Apple HIG, 44pt).
    public static let minimum: CGFloat = 44
    /// Same as minimum. Kept so apps written against Flint 1.15 and earlier still build.
    public static let touch: CGFloat = 44
  }

  public enum Typography {
    public static let display = FlintTextStyle(fontName: "OpenSans-Bold", size: 48, relativeTo: .largeTitle, lineHeight: 1.2, tracking: -1.2)
    public static let displayXl = FlintTextStyle(fontName: "OpenSans-ExtraBold", size: 56, relativeTo: .largeTitle, lineHeight: 1.08, tracking: -2)
    public static let headingH1 = FlintTextStyle(fontName: "OpenSans-Bold", size: 36, relativeTo: .largeTitle, lineHeight: 1.2, tracking: -0.8)
    public static let headingH2 = FlintTextStyle(fontName: "OpenSans-Bold", size: 24, relativeTo: .title2, lineHeight: 1.3, tracking: -0.4)
    public static let headingH3 = FlintTextStyle(fontName: "OpenSans-Bold", size: 18, relativeTo: .title3, lineHeight: 1.4, tracking: 0)
    public static let bodyLg = FlintTextStyle(fontName: "OpenSans-Regular", size: 18, relativeTo: .body, lineHeight: 1.6, tracking: 0)
    public static let bodyMd = FlintTextStyle(fontName: "OpenSans-Regular", size: 16, relativeTo: .body, lineHeight: 1.5, tracking: 0)
    public static let bodySm = FlintTextStyle(fontName: "OpenSans-Regular", size: 14, relativeTo: .subheadline, lineHeight: 1.5, tracking: 0)
    public static let labelButton = FlintTextStyle(fontName: "OpenSans-Bold", size: 14, relativeTo: .subheadline, lineHeight: 1, tracking: 0)
    public static let labelDefault = FlintTextStyle(fontName: "OpenSans-SemiBold", size: 14, relativeTo: .subheadline, lineHeight: 1.4, tracking: 0)
    public static let labelCaption = FlintTextStyle(fontName: "OpenSans-SemiBold", size: 12, relativeTo: .caption, lineHeight: 1.3, tracking: 0.5)
    public static let labelKicker = FlintTextStyle(fontName: "OpenSans-Bold", size: 12, relativeTo: .caption, lineHeight: 1.2, tracking: 1.68)
    public static let labelFinePrint = FlintTextStyle(fontName: "OpenSans-Bold", size: 12, relativeTo: .caption, lineHeight: 1.2, tracking: 0.55)
    public static let labelHelper = FlintTextStyle(fontName: "OpenSans-Regular", size: 12, relativeTo: .caption, lineHeight: 1.4, tracking: 0)
    public static let codeSm = FlintTextStyle(fontName: "IBMPlexMono-Regular", size: 14, relativeTo: .subheadline, lineHeight: 1.5, tracking: 0)
    public static let navTitleLarge = FlintTextStyle(fontName: "OpenSans-Bold", size: 34, relativeTo: .largeTitle, lineHeight: 1.2, tracking: -0.4)
    public static let navTitle = FlintTextStyle(fontName: "OpenSans-Bold", size: 17, relativeTo: .headline, lineHeight: 1.3, tracking: 0)
    public static let tabLabel = FlintTextStyle(fontName: "OpenSans-SemiBold", size: 12, relativeTo: .caption2, lineHeight: 1.2, tracking: 0)
  }

  public enum Motion {
    public enum Duration {
      public static let instant: Double = 0
      public static let fast: Double = 0.12
      public static let base: Double = 0.2
      public static let slow: Double = 0.32
    }

    public enum Easing: Sendable {
      case standard, entrance, exit, emphasis

      var controlPoints: (Double, Double, Double, Double) {
        switch self {
        case .standard: return (0.2, 0, 0, 1)
        case .entrance: return (0, 0, 0.2, 1)
        case .exit: return (0.4, 0, 1, 1)
        case .emphasis: return (0.34, 1.4, 0.64, 1)
        }
      }
    }

    /// Returns nil when reduceMotion is true, so withAnimation(...) applies the change instantly.
    /// Read reduceMotion from @Environment(\.accessibilityReduceMotion).
    public static func animation(_ easing: Easing = .standard, duration: Double = Duration.base, reduceMotion: Bool) -> Animation? {
      guard !reduceMotion, duration > 0 else { return nil }
      let p = easing.controlPoints
      return .timingCurve(p.0, p.1, p.2, p.3, duration: duration)
    }
  }
}

public struct FlintTextStyle {
  public let fontName: String
  public let size: CGFloat
  public let relativeTo: Font.TextStyle
  /// Line height as a multiple of size (CSS unitless line-height).
  public let lineHeight: CGFloat
  /// Letter spacing in points.
  public let tracking: CGFloat

  public init(fontName: String, size: CGFloat, relativeTo: Font.TextStyle, lineHeight: CGFloat, tracking: CGFloat) {
    self.fontName = fontName
    self.size = size
    self.relativeTo = relativeTo
    self.lineHeight = lineHeight
    self.tracking = tracking
  }

  /// Scales with Dynamic Type relative to `relativeTo`.
  public var font: Font { .custom(fontName, size: size, relativeTo: relativeTo) }
  /// Extra space between lines at the base size. SwiftUI adds lineSpacing on top of the font's own
  /// line height, so this is the target (size x lineHeight) minus what the font already provides.
  public var lineSpacing: CGFloat {
    #if canImport(UIKit)
    let natural = UIFont(name: fontName, size: size)?.lineHeight
    #elseif canImport(AppKit)
    let natural = NSFont(name: fontName, size: size).map { $0.ascender - $0.descender + $0.leading }
    #else
    let natural: CGFloat? = nil
    #endif
    // Open Sans hhea metrics (ascender 2189 + descender 600) / 2048 units per em, if the font is not bundled yet.
    return max(0, size * lineHeight - (natural ?? size * 1.362))
  }
}

private struct FlintTextModifier: ViewModifier {
  let style: FlintTextStyle
  @ScaledMetric private var lineSpacing: CGFloat
  @ScaledMetric private var tracking: CGFloat

  init(style: FlintTextStyle) {
    self.style = style
    _lineSpacing = ScaledMetric(wrappedValue: style.lineSpacing, relativeTo: style.relativeTo)
    _tracking = ScaledMetric(wrappedValue: style.tracking, relativeTo: style.relativeTo)
  }

  func body(content: Content) -> some View {
    content.font(style.font).lineSpacing(lineSpacing).tracking(tracking)
  }
}

public extension View {
  /// Applies a Flint type style: font, line spacing and tracking, all scaled with Dynamic Type.
  func flintText(_ style: FlintTextStyle) -> some View { modifier(FlintTextModifier(style: style)) }
}

extension Color {
  init(flintHex hex: UInt32, opacity: Double = 1) {
    self.init(.sRGB, red: Double((hex >> 16) & 0xff) / 255, green: Double((hex >> 8) & 0xff) / 255, blue: Double(hex & 0xff) / 255, opacity: opacity)
  }
}

#if canImport(UIKit) && !os(watchOS)
private func flintRGB(_ h: UInt32) -> (CGFloat, CGFloat, CGFloat) { (CGFloat((h >> 16) & 0xff) / 255, CGFloat((h >> 8) & 0xff) / 255, CGFloat(h & 0xff) / 255) }

/// Picks the value for the current traits: light or dark, and the Increase Contrast value when
/// accessibilityContrast is high. A missing contrast value falls back to light or dark.
private func flintUIColor(light: UInt32, lightOpacity: Double, dark: UInt32, darkOpacity: Double, lightContrast: UInt32?, darkContrast: UInt32?) -> UIColor {
  UIColor { traits in
    let isDark = traits.userInterfaceStyle == .dark
    let high = traits.accessibilityContrast == .high
    let hex = isDark ? (high ? (darkContrast ?? dark) : dark) : (high ? (lightContrast ?? light) : light)
    let c = flintRGB(hex)
    return UIColor(red: c.0, green: c.1, blue: c.2, alpha: isDark ? darkOpacity : lightOpacity)
  }
}

private func dynamicPlatform(light: UInt32, lightOpacity: Double = 1, dark: UInt32, darkOpacity: Double = 1, lightContrast: UInt32? = nil, darkContrast: UInt32? = nil) -> UIColor {
  flintUIColor(light: light, lightOpacity: lightOpacity, dark: dark, darkOpacity: darkOpacity, lightContrast: lightContrast, darkContrast: darkContrast)
}

private func dynamic(light: UInt32, lightOpacity: Double = 1, dark: UInt32, darkOpacity: Double = 1, lightContrast: UInt32? = nil, darkContrast: UInt32? = nil) -> Color {
  Color(uiColor: flintUIColor(light: light, lightOpacity: lightOpacity, dark: dark, darkOpacity: darkOpacity, lightContrast: lightContrast, darkContrast: darkContrast))
}
#elseif canImport(AppKit)
private func flintRGB(_ h: UInt32) -> (CGFloat, CGFloat, CGFloat) { (CGFloat((h >> 16) & 0xff) / 255, CGFloat((h >> 8) & 0xff) / 255, CGFloat(h & 0xff) / 255) }

/// macOS reports Increase contrast as the high-contrast versions of Aqua and Dark Aqua.
private func flintNSColor(light: UInt32, lightOpacity: Double, dark: UInt32, darkOpacity: Double, lightContrast: UInt32?, darkContrast: UInt32?) -> NSColor {
  NSColor(name: nil) { appearance in
    let match = appearance.bestMatch(from: [.aqua, .darkAqua, .accessibilityHighContrastAqua, .accessibilityHighContrastDarkAqua])
    let isDark = match == .darkAqua || match == .accessibilityHighContrastDarkAqua
    let high = match == .accessibilityHighContrastAqua || match == .accessibilityHighContrastDarkAqua
    let hex = isDark ? (high ? (darkContrast ?? dark) : dark) : (high ? (lightContrast ?? light) : light)
    let c = flintRGB(hex)
    return NSColor(srgbRed: c.0, green: c.1, blue: c.2, alpha: isDark ? darkOpacity : lightOpacity)
  }
}

private func dynamicPlatform(light: UInt32, lightOpacity: Double = 1, dark: UInt32, darkOpacity: Double = 1, lightContrast: UInt32? = nil, darkContrast: UInt32? = nil) -> NSColor {
  flintNSColor(light: light, lightOpacity: lightOpacity, dark: dark, darkOpacity: darkOpacity, lightContrast: lightContrast, darkContrast: darkContrast)
}

private func dynamic(light: UInt32, lightOpacity: Double = 1, dark: UInt32, darkOpacity: Double = 1, lightContrast: UInt32? = nil, darkContrast: UInt32? = nil) -> Color {
  Color(nsColor: flintNSColor(light: light, lightOpacity: lightOpacity, dark: dark, darkOpacity: darkOpacity, lightContrast: lightContrast, darkContrast: darkContrast))
}
#elseif os(watchOS)
/// watchOS is always dark and has no UIColor trait provider, so every color is its dark value.
private func dynamic(light: UInt32, lightOpacity: Double = 1, dark: UInt32, darkOpacity: Double = 1, lightContrast: UInt32? = nil, darkContrast: UInt32? = nil) -> Color {
  Color(flintHex: dark, opacity: darkOpacity)
}
#else
private func dynamic(light: UInt32, lightOpacity: Double = 1, dark: UInt32, darkOpacity: Double = 1, lightContrast: UInt32? = nil, darkContrast: UInt32? = nil) -> Color {
  Color(flintHex: light, opacity: lightOpacity)
}
#endif
