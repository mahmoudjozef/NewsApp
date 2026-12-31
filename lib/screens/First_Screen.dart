import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../model/Categers.dart';

class FirstScreen extends StatelessWidget {
  final Function OnCliked;

  FirstScreen({super.key, required this.OnCliked});

  final categers = Categers.getCategories();
  static const String routeNamed = 'FirstScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final narrow = constraints.maxWidth < 340;
          final padding = narrow ? 10.0 : 15.0;
          final width = constraints.maxWidth - padding * 2;
          final greetingSize = (width * .062).clamp(16.0, 24.0).toDouble();
          final titleSize = (width * .064).clamp(16.0, 24.0).toDouble();
          final buttonSize = (width * .047).clamp(12.0, 17.0).toDouble();
          final cardHeight = (width * .56).clamp(115.0, 230.0).toDouble();

          return ListView.separated(
            padding: EdgeInsets.fromLTRB(padding, 12, padding, 18),
            itemCount: categers.length + 1,
            separatorBuilder: (_, __) => SizedBox(height: narrow ? 10 : 12),
            itemBuilder: (context, index) {
              if (index == 0) {
                return Text(
                  'Good Morning\nHere is Some News For You.',
                  style: GoogleFonts.inter(
                    fontSize: greetingSize,
                    fontWeight: FontWeight.w500,
                    height: 1.25,
                  ),
                );
              }
              final category = categers[index - 1];
              final alignLeft = (index - 1).isOdd;
              return _CategoryCard(
                category: category,
                alignLeft: alignLeft,
                height: cardHeight,
                titleSize: titleSize,
                buttonSize: buttonSize,
                onTap: () => OnCliked(category),
              );
            },
          );
        },
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.alignLeft,
    required this.height,
    required this.titleSize,
    required this.buttonSize,
    required this.onTap,
  });

  final Categers category;
  final bool alignLeft;
  final double height;
  final double titleSize;
  final double buttonSize;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final inset = height < 150 ? 12.0 : 16.0;
    final alignment = alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.end;
    final arrow = Icon(
      alignLeft ? Icons.arrow_back_rounded : Icons.arrow_forward_rounded,
      size: buttonSize + 5,
      color: Colors.black,
    );

    return Semantics(
      button: true,
      label: 'View all ${category.description}',
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            height: height,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                const ColoredBox(color: Color(0xFF171717)),
                Image.asset(
                  category.images,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: alignLeft ? Alignment.centerRight : Alignment.centerLeft,
                      end: alignLeft ? Alignment.centerLeft : Alignment.centerRight,
                      colors: const [Color(0x15000000), Color(0xAA000000)],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(inset),
                  child: Column(
                    crossAxisAlignment: alignment,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        category.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: titleSize,
                          fontWeight: FontWeight.w700,
                          height: 1.15,
                          shadows: const [Shadow(color: Colors.black45, blurRadius: 6)],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: buttonSize * .7,
                          vertical: height < 150 ? 6 : 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: .92),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (alignLeft) ...[arrow, const SizedBox(width: 5)],
                            Text(
                              'View All',
                              style: GoogleFonts.inter(
                                color: Colors.black,
                                fontSize: buttonSize,
                                fontWeight: FontWeight.w600,
                                height: 1.2,
                              ),
                            ),
                            if (!alignLeft) ...[const SizedBox(width: 5), arrow],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
