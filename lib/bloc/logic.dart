import 'dart:core';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:universal_html/html.dart' as html;

import 'package:portafolio_app/utils/const/images_assets.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';

class PortfolioLogic extends ChangeNotifier {
  PortfolioLogic();

  // Certificates list getter
  List<Map<String, String>> get certificates => _certificates;

  // Curated list for client-facing pages (Flutter, Architecture, English)
  List<Map<String, String>> get relevantCertificates {
    final desiredOrder = [
      ImageAssets.flutter,
      ImageAssets.frontend,
      ImageAssets.english,
    ];
    final byImage = {
      for (final c in _certificates) c['image']!: c,
    };
    return [
      for (final img in desiredOrder)
        if (byImage.containsKey(img)) byImage[img]!,
    ];
  }

  // Private certificates list
  final List<Map<String, String>> _certificates = [
    {
      'title': 'Curso avanzado de Flutter',
      'image': ImageAssets.flutter,
    },
    {
      'title': 'Curso Basic English Course A1 For Beginners',
      'image': ImageAssets.english,
    },
    {
      'title': 'Curso Frameworks y Arquitecturas Frontend',
      'image': ImageAssets.frontend,
    },
    {
      'title': 'Curso Meditciones Para Seguir Aprendiendo',
      'image': ImageAssets.meditacion,
    },
    {
      'title': 'Curso Como dar Feedback',
      'image': ImageAssets.feedback,
    },
    {
      'title':
          'Curso Desarrollo de Habilidades Blandas para Equipos de Trabajo',
      'image': ImageAssets.blandas,
    },
    {
      'title': 'Curso Marca Personal',
      'image': ImageAssets.marcaPersonal,
    },
    {
      'title': 'Curso Productividad',
      'image': ImageAssets.productividad,
    },
  ];

  // Experience Data
  // Experience Data
  List<Map<String, dynamic>> getExperience(AppLocalizations t) => [
        {
          'role': t.expTropigasRole,
          'company': t.expTropigasCompany,
          'period': t.expTropigasPeriod,
          'description': t.expTropigasDesc,
        },
        {
          'role': t.expFreelanceRole,
          'company': t.expFreelanceCompany,
          'period': t.expFreelancePeriod,
          'description': t.expFreelanceDesc,
        },
        {
          'role': t.expPopoyanRole,
          'company': t.expPopoyanCompany,
          'period': t.expPopoyanPeriod,
          'description': t.expPopoyanDesc,
        },
      ];

  // Skills Data
  Map<String, List<String>> getSkills(AppLocalizations t) => {
        t.stackCatMobileMulti: [
          t.stackItemFlutter,
          t.stackItemReactNative,
        ],
        t.stackCatMobileNative: [
          t.stackItemAndroid,
          t.stackItemIOS,
        ],
        t.stackCatBackend: [
          t.stackItemNest,
          t.stackItemPython,
        ],
        t.stackCatCloud: [
          t.stackItemFirebase,
          t.stackItemLowCode,
        ],
        t.stackCatBestPractices: [
          t.stackItemCleanCode,
          t.stackItemTesting,
          t.stackItemGit,
        ],
      };

  // URL launcher method
  Future<void> launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $url';
    }
  }

  Future<bool> launchWhatsApp(String message) {
    const phoneNumber = '50242909548';
    final uri = Uri.parse(
      'https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}',
    );
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static const contactEmail = 'prosystem155@gmail.com';

  Future<bool> openEmailDraft({
    required String subject,
    required String body,
  }) {
    final uri = Uri(
      scheme: 'mailto',
      path: contactEmail,
      query: 'subject=${Uri.encodeComponent(subject)}'
          '&body=${Uri.encodeComponent(body)}',
    );
    return launchUrl(uri, webOnlyWindowName: '_self');
  }

  // Download CV method
  Future<void> downloadCV() async {
    const String assetPath = 'assets/docs/JorgeGrullon_CV.pdf';

    try {
      if (kIsWeb) {
        // Use rootBundle to load the file as bytes, ensuring we get the file regardless of host path
        final byteData = await rootBundle.load(assetPath);
        final bytes = byteData.buffer.asUint8List();

        // Create a blob and trigger a direct browser download
        final blob = html.Blob([bytes], 'application/pdf');
        final url = html.Url.createObjectUrlFromBlob(blob);

        html.AnchorElement(href: url)
          ..setAttribute('download', 'JorgeGrullon_CV.pdf')
          ..click();

        html.Url.revokeObjectUrl(url);
        return;
      }

      // For other platforms (Mobile/Desktop), use url_launcher as fallback
      // Since it's a local asset, we'd normally need a specialized tool to open it on mobile,
      // but for now, we maintain the previous logic for non-web platforms.
      const String webFallbackPath = 'assets/docs/JorgeGrullon_CV.pdf';
      final Uri uri = Uri.parse(webFallbackPath);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw 'No se pudo abrir el CV.';
      }
    } catch (e) {
      debugPrint('Error downloading CV: $e');
      throw 'No se pudo descargar el CV. Por favor, asegúrate de que el servidor se haya reiniciado correctamente.';
    }
  }
}
