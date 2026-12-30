import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/cubit.dart';
import '../demo/demo_news_repository.dart';
import '../model/NewsData.dart';
import 'WebViewScreen.dart';

class Newsscreen extends StatelessWidget {
  Newsscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var data = BlocProvider.of<HomeCubit>(context).articles;
    return Column(
      children: [
        if (isDemoMode)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Text('Sample articles · not a live news feed'),
          ),
        Expanded(
          child: ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final article = data[index];
              final date = article.publishedAt ?? '';
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Theme.of(context).colorScheme.onSurface),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: InkWell(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                ),
                                builder: (context) {
                                  return FractionallySizedBox(
                                    heightFactor: .78,
                                    child: SafeArea(
                                      child: SingleChildScrollView(
                                        padding: const EdgeInsets.all(16),
                                        child: Column(
                                          children: [
                                            ClipRRect(
                                              borderRadius: BorderRadius.circular(12),
                                              child: NewsArticleImage(article: article),
                                            ),
                                            const SizedBox(height: 12),
                                            Text(article.description ?? ''),
                                            const SizedBox(height: 12),
                                            SizedBox(
                                              width: double.infinity,
                                              height: 50,
                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                                                onPressed: () {
                                                  Navigator.pushNamed(
                                                    context,
                                                    WebViewScreen.routeName,
                                                    arguments: article,
                                                  );
                                                },
                                                child: const Text('View Full Article.', style: TextStyle(color: Colors.white)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            child: NewsArticleImage(article: article),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(article.title ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(article.author?.split(' ').first ?? ''),
                            Text(date.length >= 10 ? date.substring(0, 10) : date),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class NewsArticleImage extends StatelessWidget {
  final Articles article;
  const NewsArticleImage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final image = article.urlToImage ?? '';
    Widget placeholder(BuildContext context, Object error, StackTrace? trace) {
      return Container(height: 200, width: double.infinity,
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: const Center(child: Icon(Icons.article_outlined, size: 52)));
    }
    if (image.startsWith('assets/')) {
      return Image.asset(image, fit: BoxFit.cover, height: 200,
        width: double.infinity, errorBuilder: placeholder);
    }
    return Image.network(image, fit: BoxFit.cover, height: 200,
      width: double.infinity, errorBuilder: placeholder);
  }
}
