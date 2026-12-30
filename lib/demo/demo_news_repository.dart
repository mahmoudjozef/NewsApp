import 'package:news_app/Repostiry/Local/Home_Local_Repo.dart';
import 'package:news_app/Repostiry/Remot/Home_Remot_Repo.dart';
import 'package:news_app/model/Categers.dart';
import 'package:news_app/model/NewsData.dart';
import 'package:news_app/model/sourseResponse.dart';

/// Local, illustrative editorial examples. No requests, API key or account needed.
const bool isDemoMode = bool.fromEnvironment('DEMO', defaultValue: true);

class DemoNewsRepository implements HomeRemoteRepo, HomeLocalRepo {
  static const desks = ['Daily Briefing', 'In Focus', 'The Explainer'];
  static const stories = <String, List<(String, String, String)>>{
    'general': [
      ('A neighborhood finds a new way to connect', 'How small community projects can build stronger connections.', 'Imagine a neighborhood opening a shared reading room and a weekend swap market. Residents volunteer their time, share tools and organize activities for families. Small experiments like these can create spaces where neighbors get to know one another.'),
      ('A closer look at greener city streets', 'Street trees, shade and pedestrian-friendly spaces are all part of the conversation.', 'Imagine a city redesigning a busy street to make more room for walking, shade and public transport. A good design would balance accessibility, local businesses and safety. This illustrative article explores what planners might consider.'),
      ('Why local libraries matter', 'Libraries are more than shelves of books.', 'A library can offer quiet study space, internet access, workshops and a place to meet. These examples show how public spaces might help people learn new skills and connect with their community.'),
    ],
    'business': [
      ('Small businesses explore digital payments', 'What a move toward cashless payments could mean for local shops.', 'A hypothetical small shop compares payment options, fees and customer preferences. The owner tests a simple checkout system before rolling it out. The exercise highlights why business owners weigh convenience against transaction costs.'),
      ('Building a budget for a new project', 'A practical approach to planning expenses before launch.', 'A fictional startup estimates equipment, supplies and marketing costs before committing to a launch date. By separating fixed and variable costs, the team gets a clearer picture of how much money it might need.'),
      ('Understanding the customer experience', 'A closer look at the small decisions that shape repeat business.', 'A sample retail team reviews feedback to find friction in the customer journey. They experiment with clearer signage, shorter queues and consistent service. The examples illustrate why incremental improvements can be useful.'),
    ],
    'sports': [
      ('Training routines that focus on consistency', 'A look at preparation, recovery and teamwork in sport.', 'Imagine a team preparing for a tournament with a schedule that balances practice, rest and tactical review. Setting small goals and reviewing progress helps the team build a sustainable routine.'),
      ('A community football weekend', 'How local sports programs can bring people together.', 'This fictional event brings together amateur players, coaches and volunteers for a friendly tournament. The format emphasizes participation, organization and fair play rather than only the final score.'),
      ('Behind the scenes of a match day', 'The planning that goes into a smooth sporting event.', 'Preparing a venue involves coordinating equipment, officials and volunteers. A sample match-day checklist demonstrates the teamwork needed before the first whistle.'),
    ],
    'technology': [
      ('Designing apps with accessibility in mind', 'Simple interface choices can help more people use an app.', 'A fictional development team evaluates text contrast, screen-reader labels and touch targets in a mobile interface. Their checklist illustrates the importance of testing with varied devices and user needs.'),
      ('What makes an app feel responsive?', 'Exploring feedback, loading states and smooth navigation.', 'A sample application uses clear progress indicators and useful error messages. The development team studies where users wait and looks for ways to make the experience predictable, even on slower connections.'),
      ('A practical guide to local caching', 'How saved data can improve a reading experience.', 'Imagine a news reader saving articles that have already loaded. Local storage can make previously viewed content available again, while a clear timestamp helps users understand how recent the saved information is.'),
    ],
    'entertainment': [
      ('From the first idea to the final frame', 'A look at the creative process behind a short film.', 'A fictional filmmaking team starts with a written outline, then sketches scenes and plans shots. Editing brings the different pieces together. The example explores how collaboration shapes a creative project.'),
      ('A weekend showcase for local artists', 'Why small creative exhibitions can be memorable.', 'Imagine a community gallery hosting illustrations, photographs and crafts. The artists explain their techniques and visitors talk about the ideas behind the works. Such a showcase can encourage experimentation and conversation.'),
      ('The design of a memorable opening scene', 'Exploring visual storytelling, pacing and mood.', 'A sample production studies how composition, lighting and movement introduce a story. The creative team compares several approaches before selecting one that suits the tone they want.'),
    ],
    'health': [
      ('Making room for everyday movement', 'A general look at building practical, sustainable routines.', 'A fictional community group explores walking routes, shared activities and ways to make movement easier to fit into ordinary schedules. This is an illustrative lifestyle story, not medical advice.'),
      ('What a balanced daily routine might look like', 'Considering breaks, sleep and time away from screens.', 'A sample team experiments with reminders to take breaks and organize work into manageable sessions. Individual needs differ, and this example is not a substitute for medical advice.'),
      ('Community gardens and well-being', 'Exploring how shared activities can encourage social connection.', 'Imagine a garden where neighbors organize planting days and share what they learn. The project provides a reason to spend time outside and meet others. This fictional story illustrates community participation.'),
    ],
    'science': [
      ('Exploring the science of renewable energy', 'A simple introduction to the questions researchers investigate.', 'A sample classroom project compares sunlight, wind and storage as ways to think about electricity. The students consider how availability changes over time and why energy systems combine different approaches.'),
      ('Why observation is at the heart of science', 'How everyday experiments can illustrate careful measurement.', 'A fictional class observes how plants respond to different conditions. The students record measurements, compare results and discuss uncertainty. Their experiment illustrates why evidence matters.'),
      ('A closer look at the night sky', 'How curiosity can turn ordinary observation into learning.', 'A sample astronomy club maps visible stars and keeps an observation diary. Members compare their notes and learn why conditions such as clouds and artificial light change what can be seen.'),
    ],
  };

  @override
  Future<List<Sources>> GetSourse(String categoryId) async {
    return List.generate(desks.length, (index) => Sources(
      id: '$categoryId:$index',
      name: desks[index],
      category: categoryId,
      description: 'Illustrative demo news source.',
      language: 'en',
    ));
  }

  @override
  Future<List<Articles>> GetNews(String sourseId) async {
    final parts = sourseId.split(':');
    final category = parts.first;
    final desk = (int.tryParse(parts.last) ?? 0) % desks.length;
    final entries = stories[category] ?? stories['general']!;
    final image = Categers.getCategories()
        .firstWhere((c) => c.id == category, orElse: () => Categers.getCategories().first)
        .images;
    return List.generate(2, (index) {
      final story = entries[(index + desk) % entries.length];
      return Articles(
        source: Source(id: sourseId, name: desks[desk]),
        author: 'Demo Desk',
        title: story.$1,
        description: story.$2,
        content: story.$3,
        urlToImage: image,
        publishedAt: '2026-01-01T12:00:00Z',
      );
    });
  }
}
