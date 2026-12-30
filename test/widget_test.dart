import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/demo/demo_news_repository.dart';
import 'package:news_app/model/Categers.dart';

void main() {
  test('every category and source has local demo articles', () async {
    final repo = DemoNewsRepository();
    for (final category in Categers.getCategories()) {
      final sources = await repo.GetSourse(category.id);
      expect(sources.length, 3);
      expect(sources.map((s) => s.id).toSet().length, 3);
      for (final source in sources) {
        final articles = await repo.GetNews(source.id!);
        expect(articles.length, 2);
        expect(articles.every((a) =>
          a.source?.id == source.id &&
          a.title!.isNotEmpty &&
          a.description!.isNotEmpty &&
          a.content!.isNotEmpty &&
          a.urlToImage == category.images &&
          a.url == null), isTrue);
      }
    }
  });
}
