import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:news_app/demo/demo_news_repository.dart';
import 'package:news_app/model/NewsData.dart';
import 'NewsScreen.dart' show NewsArticleImage;

class WebViewScreen extends StatelessWidget {
  const WebViewScreen({super.key});
  static const routeName = 'webview';
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final article = args is Articles ? args : null;
    final url = article?.url ?? (args is String ? args : '');
    if (isDemoMode || kIsWeb || url.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Article')),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (isDemoMode) const Text('Sample article • Demo', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              Text(article?.title ?? 'Article', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 10),
              if (article != null) ...[
                ClipRRect(borderRadius: BorderRadius.circular(16), child: NewsArticleImage(article: article)),
                const SizedBox(height: 16),
                Text(article.source?.name ?? ''),
                const SizedBox(height: 10),
                Text(article.description ?? '', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 14),
                Text(article.content ?? ''),
              ],
            ],
          ),
        ),
      );
    }
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(url));
    return Scaffold(
      appBar: AppBar(title: const Text('Article')),
      body: WebViewWidget(controller: controller),
    );
  }
}
