import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// Safe wrappers for launching external URLs, mailto links, and copying text.
class UrlHelper {
  UrlHelper._();

  static Future<void> openUrl(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open $url')),
      );
    }
  }

  static Future<void> sendEmail(
    BuildContext context, {
    required String email,
    String? subject,
    String? body,
  }) async {
    final queryParameters = <String, String>{};
    if (subject != null && subject.isNotEmpty) {
      queryParameters['subject'] = subject;
    }
    if (body != null && body.isNotEmpty) {
      queryParameters['body'] = body;
    }
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: queryParameters.isEmpty ? null : queryParameters,
    );
    final launched = await launchUrl(uri);
    if (!launched && context.mounted) {
      await copyToClipboard(context, email, label: 'Email address');
    }
  }

  static Future<void> copyToClipboard(
    BuildContext context,
    String text, {
    String label = 'Text',
  }) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$label copied to clipboard')),
      );
    }
  }
}
