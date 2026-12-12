/// How a visitor can reach a product. Each kind has its own label and icon,
/// so a web app, a TestFlight build, a store listing, a marketing website and
/// a beta request are never confused with each other.
enum CatalogLinkKind { webApp, testFlight, googlePlay, website, betaRequest }

class CatalogLink {
  const CatalogLink(this.kind, this.url);

  final CatalogLinkKind kind;

  /// Destination for every kind except [CatalogLinkKind.betaRequest], which
  /// opens the localized request flow instead.
  final String? url;
}

/// One product in "Projects to try". Featured case studies read their name
/// and access from the same entry, so the two can never disagree.
class CatalogEntry {
  const CatalogEntry({
    required this.id,
    required this.links,
    this.featured = false,
  });

  final CatalogId id;
  final List<CatalogLink> links;

  /// Shown before the "View all" expander.
  final bool featured;

  /// No public access yet: the card says "In development" with no button.
  bool get inDevelopment => links.isEmpty;
}

enum CatalogId {
  amarillas,
  finanzasMaestras,
  eduPlay,
  pomodoroFocus,
  fitMotiv,
  proSystemSecurity,
}
