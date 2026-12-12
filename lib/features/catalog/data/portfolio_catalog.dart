import 'package:portafolio_app/features/catalog/domain/catalog_entry.dart';

/// The single list of products and how to try them. Add a Google Play,
/// TestFlight or beta-request link only after confirming the exact app, the
/// track or public listing, and that a non-admin tester can get in.
const portfolioCatalog = <CatalogEntry>[
  CatalogEntry(
    id: CatalogId.amarillas,
    featured: true,
    links: [
      CatalogLink(
        CatalogLinkKind.webApp,
        'https://yellowflowers-58d52.web.app/',
      ),
      CatalogLink(
        CatalogLinkKind.testFlight,
        'https://testflight.apple.com/join/bW12NePJ',
      ),
    ],
  ),
  CatalogEntry(
    id: CatalogId.finanzasMaestras,
    featured: true,
    links: [
      CatalogLink(
        CatalogLinkKind.testFlight,
        'https://testflight.apple.com/join/2DYkgW28',
      ),
    ],
  ),
  CatalogEntry(
    id: CatalogId.eduPlay,
    featured: true,
    links: [
      CatalogLink(CatalogLinkKind.webApp, 'https://eduplay-prod.web.app/'),
    ],
  ),
  CatalogEntry(id: CatalogId.pomodoroFocus, links: []),
  CatalogEntry(id: CatalogId.fitMotiv, links: []),
  CatalogEntry(
    id: CatalogId.proSystemSecurity,
    links: [
      CatalogLink(
        CatalogLinkKind.website,
        'https://prosystem-security.web.app/',
      ),
    ],
  ),
];

CatalogEntry catalogEntry(CatalogId id) =>
    portfolioCatalog.firstWhere((entry) => entry.id == id);
