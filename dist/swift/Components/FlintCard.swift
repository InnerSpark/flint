// GENERATED copy of swift/Components/FlintCard.swift. Edit the source, not this file.
// Flint SwiftUI components (ASDS-38). Shared by every brand product: the build copies this folder
// next to each brand's generated tokens, so `Flint.*` here resolves to that brand.
import SwiftUI

public extension View {
  /// Flint card: default surface, card radius, hairline edge. A plain card's edge is decorative;
  /// the card's contents carry the meaning. Pass `interactive: true` when the card itself is a
  /// button or link: its edge is then a control edge (`Component.cardBorderInteractive`, 3:1 in
  /// light and dark, 4.5:1 with Increase Contrast), so people can see it's one thing to press.
  /// With Increase Contrast on, every card edge clears 3:1.
  func flintCard(padding: CGFloat = Flint.Space.s16, interactive: Bool = false) -> some View {
    self
      .padding(padding)
      .frame(maxWidth: .infinity, alignment: .topLeading)
      .background(Flint.Component.cardBg, in: RoundedRectangle(cornerRadius: Flint.Component.cardRadius, style: .continuous))
      .overlay(
        RoundedRectangle(cornerRadius: Flint.Component.cardRadius, style: .continuous)
          .strokeBorder(interactive ? Flint.Component.cardBorderInteractive : Flint.Component.cardBorder, lineWidth: 1)
      )
  }
}
