import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

import 'package:portafolio_app/bloc/logic.dart';
import 'package:portafolio_app/features/catalog/data/portfolio_catalog.dart';
import 'package:portafolio_app/features/catalog/domain/catalog_entry.dart';
import 'package:portafolio_app/features/catalog/presentation/catalog_strings.dart';
import 'package:portafolio_app/features/projects/widgets/beta_request_sheet.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/widgets/focus_ring.dart';
import 'package:portafolio_app/utils/widgets/responsive/responsive.dart';
import 'package:portafolio_app/utils/widgets/section_header.dart';

/// Shared state for the catalog: whether "View all" is open, plus a key per
/// card so other sections (the featured cases) can scroll to an entry.
class CatalogController extends ChangeNotifier {
  CatalogController({
    List<CatalogEntry> entries = portfolioCatalog,
    this.openUrl = _launch,
  })  : _entries = entries,
        cardKeys = {for (final e in entries) e.id: GlobalKey()};

  static Future<bool> _launch(Uri uri) => url_launcher.launchUrl(uri);

  /// Opens a catalog destination; injected in tests.
  final Future<bool> Function(Uri uri) openUrl;

  final List<CatalogEntry> _entries;
  final Map<CatalogId, GlobalKey> cardKeys;
  bool _expanded = false;

  bool get expanded => _expanded;
  List<CatalogEntry> get featured => [
        for (final e in _entries)
          if (e.featured) e,
      ];
  List<CatalogEntry> get others => [
        for (final e in _entries)
          if (!e.featured) e,
      ];

  void toggle() {
    _expanded = !_expanded;
    notifyListeners();
  }

  /// Opens "View all" if needed, then scrolls the entry's card into view.
  void reveal(CatalogId id) {
    if (!_expanded && others.any((e) => e.id == id)) {
      _expanded = true;
      notifyListeners();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = cardKeys[id]?.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          alignment: 0.2,
          duration: const Duration(milliseconds: 300),
        );
      }
    });
  }
}

/// "Proyectos para probar / Projects to try".
class CatalogSection extends StatelessWidget {
  const CatalogSection({super.key, required this.controller});

  final CatalogController controller;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: isMobile ? 400 : 1050),
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            Widget cards(List<CatalogEntry> entries) => Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final entry in entries)
                      CatalogCard(
                        key: controller.cardKeys[entry.id],
                        entry: entry,
                        onOpen: controller.openUrl,
                      ),
                  ],
                );

            return Column(
              children: [
                SectionHeader(title: t.catalogTitle, intro: t.catalogIntro),
                const SizedBox(height: 40),
                cards(controller.featured),
                // Disclosure pattern: the toggle comes before the cards it
                // reveals, so the next Tab after opening reaches them.
                if (controller.others.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Semantics(
                    expanded: controller.expanded,
                    child: TextButton.icon(
                      onPressed: controller.toggle,
                      icon: Icon(
                        controller.expanded
                            ? Icons.expand_less
                            : Icons.expand_more,
                      ),
                      label: Text(
                        controller.expanded
                            ? t.catalogViewLess
                            : t.catalogViewAll,
                      ),
                      style: withFocusRing(
                        TextButton.styleFrom(
                          foregroundColor: const Color(0xFFC4B5FD),
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (controller.expanded) ...[
                    const SizedBox(height: 24),
                    cards(controller.others),
                  ],
                ],
                const SizedBox(height: 40),
                Text(
                  t.productsGithubNote,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFFB4B4C0),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => context
                      .read<PortfolioLogic>()
                      .launchURL('https://github.com/GrullonDev'),
                  style: withFocusRing(
                    ElevatedButton.styleFrom(
                      backgroundColor: kCtaFill,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  icon: const Icon(Icons.code),
                  label: Text(
                    t.productsGithubCta,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class CatalogCard extends StatelessWidget {
  const CatalogCard({super.key, required this.entry, required this.onOpen});

  final CatalogEntry entry;
  final Future<bool> Function(Uri uri) onOpen;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final name = entry.id.name(t);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFF151921),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF7B61FF).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    entry.id.icon,
                    color: const Color(0xFFC4B5FD),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              entry.id.benefit(t),
              style: const TextStyle(
                fontSize: 15,
                height: 1.45,
                color: Color(0xFFD1D5DB),
              ),
            ),
            const SizedBox(height: 20),
            if (entry.inDevelopment)
              const InDevelopmentTag()
            else
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final link in entry.links)
                    CatalogLinkButton(
                      link: link,
                      productName: name,
                      onOpen: onOpen,
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class CatalogLinkButton extends StatelessWidget {
  const CatalogLinkButton({
    super.key,
    required this.link,
    required this.productName,
    required this.onOpen,
  });

  final CatalogLink link;
  final String productName;
  final Future<bool> Function(Uri uri) onOpen;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return OutlinedButton.icon(
      onPressed: () {
        if (link.kind == CatalogLinkKind.betaRequest) {
          showBetaRequestSheet(context, projectName: productName);
          return;
        }
        onOpen(Uri.parse(link.url!));
      },
      icon: link.kind.icon,
      label: Text(link.kind.label(t)),
      style: withFocusRing(
        OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),
        idle: const BorderSide(color: Colors.white24),
      ),
    );
  }
}

class InDevelopmentTag extends StatelessWidget {
  const InDevelopmentTag({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2152),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.construction, size: 16, color: Color(0xFFC4B5FD)),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              AppLocalizations.of(context).catalogInDevelopment,
              style: const TextStyle(
                color: Color(0xFFE5E0FF),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
