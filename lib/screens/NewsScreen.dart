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
    final data = context.read<HomeCubit>().articles;
    final narrow = MediaQuery.sizeOf(context).width < 340;
    return Column(
      children: [
        if (isDemoMode)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Text('Sample articles · not a live news feed',
              style: TextStyle(fontSize: narrow ? 11 : 13),
              textAlign: TextAlign.center),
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
                                        padding: EdgeInsets.all(narrow ? 12 : 16),
                                        child: Column(
                                          children: [
                                            ClipRRect(
                                              borderRadius: BorderRadius.circular(12),
                                              child: NewsArticleImage(article: article),
                                            ),
                                            const SizedBox(height: 12),
                                            Text(article.title ?? '',
                                              style: TextStyle(fontSize: narrow ? 16 : 18, fontWeight: FontWeight.w600)),
                                            const SizedBox(height: 8),
                                            Text(article.description ?? '', style: TextStyle(fontSize: narrow ? 13 : 15)),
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
                                                child: Text('View Full Article.', style: TextStyle(color: Colors.white, fontSize: narrow ? 13 : 15), textAlign: TextAlign.center),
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
                        Text(article.title ?? '', textAlign: TextAlign.center,
                          style: TextStyle(fontSize: narrow ? 14 : 16, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(child: Text(article.author?.split(' ').first ?? '',
                              style: TextStyle(fontSize: narrow ? 12 : 14), overflow: TextOverflow.ellipsis)),
                            const SizedBox(width: 8),
                            Flexible(child: Text(date.length >= 10 ? date.substring(0, 10) : date,
                              style: TextStyle(fontSize: narrow ? 12 : 14), textAlign: TextAlign.end)),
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
    return LayoutBuilder(builder: (context, constraints) {
      final height = (constraints.maxWidth * .56).clamp(105.0, 200.0).toDouble();
      Widget placeholder(BuildContext context, Object error, StackTrace? trace) {
        return Container(
          height: height, width: double.infinity,
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: const Center(child: Icon(Icons.article_outlined, size: 42)),
        );
      }
      if (image.startsWith('assets/')) {
        return Image.asset(image, fit: BoxFit.cover, height: height,
          width: double.infinity, errorBuilder: placeholder);
      }
      return Image.network(image, fit: BoxFit.cover, height: height,
        width: double.infinity, errorBuilder: placeholder);
    });
  }
}
