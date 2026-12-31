import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/di.dart';
import '../bloc/cubit.dart';
import '../bloc/states.dart';
import 'NewsScreen.dart';

class Soursesview extends StatelessWidget {
  final String categoryId;

  Soursesview({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider(
        create: (context) => getIt<HomeCubit>()..GetSourse(categoryId),
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            final data = context.read<HomeCubit>();
            final narrow = MediaQuery.sizeOf(context).width < 340;
            if (state is GetSoursesLodingState) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is GtSoursesErorrState) {
              return _StatusMessage(
                message: 'Unable to load news sources.',
                retry: () => data.GetSourse(categoryId),
              );
            }
            if (data.sourses.isEmpty) {
              return const _StatusMessage(message: 'No news sources available.');
            }
            return DefaultTabController(
              initialIndex: data.selectedIndex.clamp(0, data.sourses.length - 1).toInt(),
              length: data.sourses.length,
              child: Column(
                children: [
                  TabBar(
                    onTap: data.ChangeSelected,
                    isScrollable: true,
                    dividerColor: Colors.transparent,
                    tabAlignment: TabAlignment.start,
                    labelPadding: EdgeInsets.symmetric(horizontal: narrow ? 10 : 16),
                    labelStyle: TextStyle(fontSize: narrow ? 13 : 15, fontWeight: FontWeight.w600),
                    labelColor: Theme.of(context).colorScheme.onSurface,
                    indicatorColor: Theme.of(context).colorScheme.onSurface,
                    tabs: data.sourses.map((e) => Tab(text: e.name ?? '')).toList(),
                  ),
                  Expanded(
                    child: state is GetNewsLodingState
                        ? const Center(child: CircularProgressIndicator())
                        : state is GetNewsErorrState
                            ? _StatusMessage(
                                message: 'Unable to load articles.',
                                retry: () => data.GetNews(),
                              )
                            : data.articles.isEmpty
                                ? const _StatusMessage(message: 'No articles in this source.')
                                : Newsscreen(),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _StatusMessage extends StatelessWidget {
  final String message;
  final VoidCallback? retry;
  const _StatusMessage({required this.message, this.retry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            if (retry != null) ...[
              const SizedBox(height: 8),
              TextButton(onPressed: retry, child: const Text('Try again')),
            ],
          ],
        ),
      ),
    );
  }
}
