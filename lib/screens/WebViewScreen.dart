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
    final narrow = MediaQuery.sizeOf(context).width < 340;
    final args = ModalRoute.of(context)?.settings.arguments;
    final article = args is Articles ? args : null;
    final url = article?.url ?? (args is String ? args : '');
    if (isDemoMode || kIsWeb || url.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Article')),
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(narrow ? 12 : 16),
            children: [
              if (isDemoMode) const Text('Sample article • Demo', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              Text(article?.title ?? 'Article', style: TextStyle(fontSize: narrow ? 20 : 24, fontWeight: FontWeight.w600, height: 1.25)),
              const SizedBox(height: 10),
              if (article != null) ...[
                ClipRRect(borderRadius: BorderRadius.circular(16), child: NewsArticleImage(article: article)),
                const SizedBox(height: 16),
                Text(article.source?.name ?? ''),
                const SizedBox(height: 10),
                Text(article.description ?? '', style: TextStyle(fontSize: narrow ? 15 : 17, fontWeight: FontWeight.w500, height: 1.3)),
                const SizedBox(height: 14),
                Text(article.content ?? '', style: TextStyle(fontSize: narrow ? 13 : 15, height: 1.5)),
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
