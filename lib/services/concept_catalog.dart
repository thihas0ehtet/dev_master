import '../models/concept_item.dart';
import '../viewmodels/settings_viewmodel.dart';

class ConceptCatalog {
  static const items = <ConceptItem>[
    ConceptItem(
      title: 'Encapsulation',
      route: '/oop/encapsulation',
      category: 'OOP Concepts',
      subtitle: 'Protect internal movie state',
      conceptImage: '',
      description:
          'Encapsulation keeps internal state private and exposes a safe API. Here, a movie rating can only be updated through a controlled method that enforces valid values.',
      usage: 'Wrap mutable data with getters and setters in models.',
      pros: 'This keeps state safer and APIs clearer.',
      cons: 'It can add boilerplate and make testing harder if overused.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Encapsulation: keep rating rules inside the class.
class RatingBox {
  double _rating = 0;

  double get rating => _rating;

  void update(double value) {
    // Clamp to valid range for movie ratings.
    _rating = value.clamp(0.0, 5.0);
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Encapsulation: keep rating rules inside the class.
final class RatingBox {
  private var rating: Double = 0

  var value: Double { rating }

  func update(_ value: Double) {
    // Clamp to valid range for movie ratings.
    rating = min(max(value, 0.0), 5.0)
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Encapsulation: keep rating rules inside the class.
class RatingBox {
  private var rating = 0.0

  val value: Double
    get() = rating

  fun update(value: Double) {
    // Clamp to valid range for movie ratings.
    rating = value.coerceIn(0.0, 5.0)
  }
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Inheritance',
      route: '/oop/inheritance',
      category: 'OOP Concepts',
      subtitle: 'Extend movie behavior',
      conceptImage: '',
      description:
          'Inheritance lets a child class reuse and extend behavior from a parent class. AnimatedMovie builds on Movie and adds studio-specific context.',
      usage: 'Share base behavior across related widgets or services.',
      pros: 'This enables reuse of common logic.',
      cons: 'It can create tight coupling and fragile hierarchies.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Inheritance: AnimatedMovie extends Movie.
class Movie {
  final String title;
  final int year;

  Movie(this.title, this.year);

  String summary() => '\$title (\$year)';
}

class AnimatedMovie extends Movie {
  final String studio;

  AnimatedMovie(super.title, super.year, this.studio);

  @override
  String summary() => '\${super.summary()} • Studio: \$studio';
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Inheritance: AnimatedMovie extends Movie.
class Movie {
  let title: String
  let year: Int

  init(_ title: String, _ year: Int) {
    self.title = title
    self.year = year
  }

  func summary() -> String {
    "(title) ((year))"
  }
}

final class AnimatedMovie: Movie {
  let studio: String

  init(_ title: String, _ year: Int, _ studio: String) {
    self.studio = studio
    super.init(title, year)
  }

  override func summary() -> String {
    "(super.summary()) • Studio: (studio)"
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Inheritance: AnimatedMovie extends Movie.
open class Movie(val title: String, val year: Int) {
  open fun summary(): String = "\$title (\$year)"
}

class AnimatedMovie(
  title: String,
  year: Int,
  val studio: String
) : Movie(title, year) {
  override fun summary(): String = "\${super.summary()} • Studio: \$studio"
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Polymorphism',
      route: '/oop/polymorphism',
      category: 'OOP Concepts',
      subtitle: 'Many forms, one interface',
      conceptImage: '',
      description:
          'Polymorphism allows different types to be treated as the same interface. Each MovieAction responds to run() in its own way.',
      usage: 'Swap implementations via a common interface at runtime.',
      pros: 'This makes code flexible and easier to test.',
      cons: 'It adds indirection that can be harder to trace.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Polymorphism: different classes share the same interface.
abstract class MovieAction {
  String run(String title);
}

class PlayAction implements MovieAction {
  @override
  String run(String title) => 'Playing "\$title"';
}

class ShareAction implements MovieAction {
  @override
  String run(String title) => 'Sharing "\$title" with friends';
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Polymorphism: different classes share the same interface.
protocol MovieAction {
  func run(_ title: String) -> String
}

struct PlayAction: MovieAction {
  func run(_ title: String) -> String { "Playing "(title)"" }
}

struct ShareAction: MovieAction {
  func run(_ title: String) -> String { "Sharing "(title)" with friends" }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Polymorphism: different classes share the same interface.
interface MovieAction {
  fun run(title: String): String
}

class PlayAction : MovieAction {
  override fun run(title: String) = "Playing "\$title""
}

class ShareAction : MovieAction {
  override fun run(title: String) = "Sharing "\$title" with friends"
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Abstraction',
      route: '/oop/abstraction',
      category: 'OOP Concepts',
      subtitle: 'Hide details, expose intent',
      conceptImage: '',
      description:
          'Abstraction focuses on what an object does, not how it does it. Switching renderers doesn’t change how the screen uses them.',
      usage: 'Expose use cases and hide data sources behind interfaces.',
      pros: 'This reduces coupling and makes change easier.',
      cons: 'It can overcomplicate simple flows.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Abstraction: hide rendering details behind an interface.
abstract class MovieRenderer {
  String render(String title);
}

class TextRenderer implements MovieRenderer {
  @override
  String render(String title) => '🎬 \$title';
}

class PosterRenderer implements MovieRenderer {
  @override
  String render(String title) => '[\$title Poster]';
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Abstraction: hide rendering details behind an interface.
protocol MovieRenderer {
  func render(_ title: String) -> String
}

struct TextRenderer: MovieRenderer {
  func render(_ title: String) -> String { "🎬 (title)" }
}

struct PosterRenderer: MovieRenderer {
  func render(_ title: String) -> String { "[(title) Poster]" }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Abstraction: hide rendering details behind an interface.
interface MovieRenderer {
  fun render(title: String): String
}

class TextRenderer : MovieRenderer {
  override fun render(title: String) = "🎬 \$title"
}

class PosterRenderer : MovieRenderer {
  override fun render(title: String) = "[\$title Poster]"
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Generic Types',
      route: '/oop/generics',
      category: 'OOP Concepts',
      subtitle: 'Reusable movie data types',
      conceptImage: '',
      description:
          'Generics allow you to write reusable, type-safe classes. A Repository can store any type of movie data without duplication.',
      usage: 'Build reusable repositories and UI helpers with generics.',
      pros: 'This provides type-safe reuse.',
      cons: 'It can lead to verbose type signatures.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Generics: reuse logic for any type.
class Repository<T> {
  final List<T> _items = [];

  void add(T item) => _items.add(item);
  List<T> all() => List.unmodifiable(_items);
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Generics: reuse logic for any type.
final class Repository<T> {
  private var items: [T] = []

  func add(_ item: T) { items.append(item) }
  func all() -> [T] { items }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Generics: reuse logic for any type.
class Repository<T> {
  private val items = mutableListOf<T>()

  fun add(item: T) = items.add(item)
  fun all(): List<T> = items.toList()
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Composition',
      route: '/oop/composition',
      category: 'OOP Concepts',
      subtitle: 'Build movies from parts',
      conceptImage: '',
      description:
          'Composition builds complex objects from smaller ones. A movie can include a Director object instead of duplicating director data.',
      usage: 'Assemble features from smaller services and value objects.',
      pros: 'This is flexible and avoids inheritance traps.',
      cons: 'It requires more wiring code.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Composition: a movie is built from smaller parts.
class Director {
  final String name;
  Director(this.name);
}

class MovieWithDirector {
  final String title;
  final Director director;

  MovieWithDirector(this.title, this.director);
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Composition: a movie is built from smaller parts.
struct Director {
  let name: String
}

struct MovieWithDirector {
  let title: String
  let director: Director
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Composition: a movie is built from smaller parts.
data class Director(val name: String)

data class MovieWithDirector(
  val title: String,
  val director: Director
)
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Aggregation',
      route: '/oop/aggregation',
      category: 'OOP Concepts',
      subtitle: 'Loose coupling with casts',
      conceptImage: '',
      description:
          'Aggregation models a “has-a” relationship without ownership. Cast members can exist without the Cast object.',
      usage: 'Inject collaborators without owning their lifecycle.',
      pros: 'This reduces ownership coupling.',
      cons: 'It can make lifecycles less clear.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Aggregation: objects can live independently.
class Actor {
  final String name;
  Actor(this.name);
}

class Cast {
  final List<Actor> members;
  Cast(this.members);
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Aggregation: objects can live independently.
struct Actor {
  let name: String
}

struct Cast {
  let members: [Actor]
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Aggregation: objects can live independently.
data class Actor(val name: String)

data class Cast(val members: List<Actor>)
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Reference vs Value',
      route: '/oop/reference-value',
      category: 'OOP Concepts',
      subtitle: 'Understand Dart semantics',
      conceptImage: '',
      description:
          'Reference types share the same instance, while value types create new copies. Dart classes behave like references, but immutability gives value-like behavior.',
      usage: 'Choose immutable value objects for predictable state updates.',
      pros: 'This makes state updates more predictable.',
      cons: 'It may create extra copies for large data.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Reference vs Value: objects vs immutable data.
class MovieRef {
  String title;
  MovieRef(this.title);
}

class MovieValue {
  final String title;
  MovieValue(this.title);

  MovieValue copyWith({String? title}) => MovieValue(title ?? this.title);
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Reference vs Value: objects vs immutable data.
final class MovieRef {
  var title: String
  init(_ title: String) { self.title = title }
}

struct MovieValue {
  let title: String

  func copyWith(title: String? = nil) -> MovieValue {
    MovieValue(title: title ?? self.title)
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Reference vs Value: objects vs immutable data.
class MovieRef(var title: String)

data class MovieValue(val title: String) {
  fun copyWith(title: String = this.title) = MovieValue(title)
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Single Responsibility',
      route: '/solid/srp',
      category: 'SOLID Principles',
      subtitle: 'One reason to change',
      conceptImage: '',
      description:
          'Each class has a single responsibility. Formatting is separate from printing so changes stay isolated.',
      usage: 'Split UI, state, and data layers into focused components.',
      pros: 'This makes changes simpler and tests cleaner.',
      cons: 'It can introduce more files and boundaries.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Single Responsibility: one reason to change.
class MovieFormatter {
  String format(String title, double rating) => '\$title • \${rating.toStringAsFixed(1)}';
}

class MoviePrinter {
  void printLine(String text) {
    // Send to UI/logging system.
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Single Responsibility: one reason to change.
final class MovieFormatter {
  func format(_ title: String, _ rating: Double) -> String {
    "(title) • (String(format: "%.1f", rating))"
  }
}

final class MoviePrinter {
  func printLine(_ text: String) {
    // Send to UI/logging system.
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Single Responsibility: one reason to change.
class MovieFormatter {
  fun format(title: String, rating: Double) =
    "\$title • \${"%.1f".format(rating)}"
}

class MoviePrinter {
  fun printLine(text: String) {
    // Send to UI/logging system.
  }
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Open-Closed',
      route: '/solid/ocp',
      category: 'SOLID Principles',
      subtitle: 'Extend without modifying',
      conceptImage: '',
      description:
          'Classes are open for extension but closed for modification. Swap in a new strategy without touching existing logic.',
      usage: 'Add new behavior via new classes instead of edits.',
      pros: 'This keeps core logic stable.',
      cons: 'It requires good abstractions to work well.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Open-Closed: extend behavior without modifying core logic.
abstract class RecommendationStrategy {
  String pick();
}

class TrendingStrategy implements RecommendationStrategy {
  @override
  String pick() => 'Trending: Flutter & the City';
}

class CriticsChoiceStrategy implements RecommendationStrategy {
  @override
  String pick() => 'Critics Choice: Patterns of Tomorrow';
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Open-Closed: extend behavior without modifying core logic.
protocol RecommendationStrategy {
  func pick() -> String
}

struct TrendingStrategy: RecommendationStrategy {
  func pick() -> String { "Trending: Flutter & the City" }
}

struct CriticsChoiceStrategy: RecommendationStrategy {
  func pick() -> String { "Critics Choice: Patterns of Tomorrow" }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Open-Closed: extend behavior without modifying core logic.
interface RecommendationStrategy {
  fun pick(): String
}

class TrendingStrategy : RecommendationStrategy {
  override fun pick() = "Trending: Flutter & the City"
}

class CriticsChoiceStrategy : RecommendationStrategy {
  override fun pick() = "Critics Choice: Patterns of Tomorrow"
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Liskov Substitution',
      route: '/solid/lsp',
      category: 'SOLID Principles',
      subtitle: 'Subtypes stay compatible',
      conceptImage: '',
      description:
          'Subtypes should be replaceable without breaking expectations. Both players provide a valid play() response.',
      usage: 'Ensure mocks and subclasses honor base contracts.',
      pros: 'This preserves reliable polymorphism.',
      cons: 'It adds design constraints on subclasses.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Liskov Substitution: subclasses must honor base contracts.
abstract class MoviePlayer {
  String play();
}

class StreamingPlayer implements MoviePlayer {
  @override
  String play() => 'Streaming movie now.';
}

class OfflinePlayer implements MoviePlayer {
  @override
  String play() => 'Playing downloaded movie.';
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Liskov Substitution: subclasses must honor base contracts.
protocol MoviePlayer {
  func play() -> String
}

struct StreamingPlayer: MoviePlayer {
  func play() -> String { "Streaming movie now." }
}

struct OfflinePlayer: MoviePlayer {
  func play() -> String { "Playing downloaded movie." }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Liskov Substitution: subclasses must honor base contracts.
interface MoviePlayer {
  fun play(): String
}

class StreamingPlayer : MoviePlayer {
  override fun play() = "Streaming movie now."
}

class OfflinePlayer : MoviePlayer {
  override fun play() = "Playing downloaded movie."
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Interface Segregation',
      route: '/solid/isp',
      category: 'SOLID Principles',
      subtitle: 'Slim interfaces',
      conceptImage: '',
      description:
          'Clients shouldn’t be forced to depend on methods they don’t use. Split streaming and downloading into focused interfaces.',
      usage: 'Create small interfaces per feature instead of one big one.',
      pros: 'This reduces unused methods in clients.',
      cons: 'It can increase the number of interfaces to manage.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Interface Segregation: keep interfaces small.
abstract class Streamable {
  String stream();
}

abstract class Downloadable {
  String download();
}

class MovieStream implements Streamable {
  @override
  String stream() => 'Streaming a 4K movie.';
}

class MovieDownload implements Downloadable {
  @override
  String download() => 'Downloading movie for offline use.';
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Interface Segregation: keep interfaces small.
protocol Streamable {
  func stream() -> String
}

protocol Downloadable {
  func download() -> String
}

struct MovieStream: Streamable {
  func stream() -> String { "Streaming a 4K movie." }
}

struct MovieDownload: Downloadable {
  func download() -> String { "Downloading movie for offline use." }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Interface Segregation: keep interfaces small.
interface Streamable {
  fun stream(): String
}

interface Downloadable {
  fun download(): String
}

class MovieStream : Streamable {
  override fun stream() = "Streaming a 4K movie."
}

class MovieDownload : Downloadable {
  override fun download() = "Downloading movie for offline use."
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Dependency Inversion',
      route: '/solid/dip',
      category: 'SOLID Principles',
      subtitle: 'Depend on abstractions',
      conceptImage: '',
      description:
          'High-level modules shouldn’t depend on low-level details. Both sources satisfy the same MovieSource abstraction.',
      usage: 'Inject repositories into view models via abstractions.',
      pros: 'This makes swapping and testing easy.',
      cons: 'It needs clear contracts and boundaries.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Dependency Inversion: depend on abstractions.
abstract class MovieSource {
  String fetch();
}

class RemoteMovieSource implements MovieSource {
  @override
  String fetch() => 'Remote: Patterns of Tomorrow';
}

class LocalMovieSource implements MovieSource {
  @override
  String fetch() => 'Local cache: Flutter & the City';
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Dependency Inversion: depend on abstractions.
protocol MovieSource {
  func fetch() -> String
}

struct RemoteMovieSource: MovieSource {
  func fetch() -> String { "Remote: Patterns of Tomorrow" }
}

struct LocalMovieSource: MovieSource {
  func fetch() -> String { "Local cache: Flutter & the City" }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Dependency Inversion: depend on abstractions.
interface MovieSource {
  fun fetch(): String
}

class RemoteMovieSource : MovieSource {
  override fun fetch() = "Remote: Patterns of Tomorrow"
}

class LocalMovieSource : MovieSource {
  override fun fetch() = "Local cache: Flutter & the City"
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Singleton',
      route: '/patterns/singleton',
      category: 'Design Patterns',
      subtitle: 'Single movie cache',
      conceptImage: 'https://refactoring.guru/images/patterns/content/singleton/singleton-2x.png',
      description:
          'Singleton is a creational design pattern that lets you ensure that a class has only one instance, while providing a global access point to this instance. Singleton ensures only one instance exists. Every MovieCache() call returns the same object.',
      usage: 'Use for a global cache or analytics client sparingly.',
      pros:
          'You can be sure that a class has only a single instance. You gain a global access point to that instance. The singleton object is initialized only when it’s requested for the first time.',
      cons:
          'Violates the Single Responsibility Principle. The pattern solves two problems at the time. The Singleton pattern can mask bad design, for instance, when the components of the program know too much about each other.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Singleton: one instance for the entire app.
class MovieCache {
  MovieCache._();
  static final MovieCache _instance = MovieCache._();

  factory MovieCache() => _instance;

  int hits = 0;
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Singleton: one instance for the entire app.
final class MovieCache {
  static let shared = MovieCache()
  private init() {}

  var hits = 0
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Singleton: one instance for the entire app.
object MovieCache {
  var hits = 0
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Factory',
      route: '/patterns/factory',
      category: 'Design Patterns',
      subtitle: 'Create movies by type',
      conceptImage: 'https://refactoring.guru/images/patterns/content/factory-method/factory-method-en-2x.png',
      description:
          'Factories encapsulate object creation. The UI just asks for a type and gets the correct movie instance.',
      usage: 'Build objects based on config or type in one place.',
      pros: 'This centralizes creation logic.',
      cons: 'It can become a God class if it grows.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Factory: centralize object creation.
class MovieFactory {
  MovieData create(String type) {
    switch (type) {
      case 'drama':
        return MovieData('The River of Ideas', 'Drama');
      case 'sci-fi':
      default:
        return MovieData('Patterns of Tomorrow', 'Sci-Fi');
    }
  }
}

class MovieData {
  final String title;
  final String genre;
  MovieData(this.title, this.genre);
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Factory: centralize object creation.
final class MovieFactory {
  func create(_ type: String) -> MovieData {
    switch type {
    case "drama":
      return MovieData(title: "The River of Ideas", genre: "Drama")
    default:
      return MovieData(title: "Patterns of Tomorrow", genre: "Sci-Fi")
    }
  }
}

struct MovieData {
  let title: String
  let genre: String
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Factory: centralize object creation.
class MovieFactory {
  fun create(type: String): MovieData =
    when (type) {
      "drama" -> MovieData("The River of Ideas", "Drama")
      else -> MovieData("Patterns of Tomorrow", "Sci-Fi")
    }
}

data class MovieData(val title: String, val genre: String)
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Observer',
      route: '/patterns/observer',
      category: 'Design Patterns',
      subtitle: 'Notify watchers',
      conceptImage: 'https://refactoring.guru/images/patterns/content/observer/observer-2x.png',
      description:
          'Observer lets multiple listeners react to updates. Here, a notifier broadcasts changes to its subscribers.',
      usage: 'Notify UI listeners when state changes.',
      pros: 'This keeps components loosely coupled and reactive.',
      cons: 'Debugging event chains can be tricky.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Observer: listeners react to changes.
class MovieNotifier {
  final List<void Function(String)> _listeners = [];

  void addListener(void Function(String) listener) => _listeners.add(listener);

  void notify(String message) {
    for (final listener in _listeners) {
      listener(message);
    }
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Observer: listeners react to changes.
final class MovieNotifier {
  private var listeners: [(String) -> Void] = []

  func addListener(_ listener: @escaping (String) -> Void) {
    listeners.append(listener)
  }

  func notify(_ message: String) {
    listeners.forEach { \$0(message) }
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Observer: listeners react to changes.
class MovieNotifier {
  private val listeners = mutableListOf<(String) -> Unit>()

  fun addListener(listener: (String) -> Unit) = listeners.add(listener)

  fun notify(message: String) {
    listeners.forEach { it(message) }
  }
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Strategy',
      route: '/patterns/strategy',
      category: 'Design Patterns',
      subtitle: 'Swap recommendation logic',
      conceptImage: 'https://refactoring.guru/images/patterns/content/strategy/strategy-2x.png',
      description:
          'Strategy lets you swap algorithms without changing the client. Pick a sorting strategy for movie recommendations.',
      usage: 'Swap pricing, sorting, or validation rules at runtime.',
      pros: 'This enables flexible behavior at runtime.',
      cons: 'It creates more classes to track.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Strategy: swap algorithms at runtime.
typedef SortStrategy = List<Movie> Function(List<Movie> movies);

List<Movie> byRating(List<Movie> movies) =>
    [...movies]..sort((a, b) => b.rating.compareTo(a.rating));

List<Movie> byYear(List<Movie> movies) =>
    [...movies]..sort((a, b) => b.year.compareTo(a.year));
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Strategy: swap algorithms at runtime.
typealias SortStrategy = ([Movie]) -> [Movie]

func byRating(_ movies: [Movie]) -> [Movie] {
  movies.sorted { \$0.rating > \$1.rating }
}

func byYear(_ movies: [Movie]) -> [Movie] {
  movies.sorted { \$0.year > \$1.year }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Strategy: swap algorithms at runtime.
typealias SortStrategy = (List<Movie>) -> List<Movie>

fun byRating(movies: List<Movie>): List<Movie> =
  movies.sortedByDescending { it.rating }

fun byYear(movies: List<Movie>): List<Movie> =
  movies.sortedByDescending { it.year }
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Decorator',
      route: '/patterns/decorator',
      category: 'Design Patterns',
      subtitle: 'Add features to movies',
      conceptImage: 'https://refactoring.guru/images/patterns/content/decorator/decorator-2x.png',
      description:
          'Decorator wraps objects to add behavior. A SnackBundle decorates a ticket with extra perks and cost.',
      usage: 'Wrap services to add logging or caching.',
      pros: 'This adds features without changing core behavior.',
      cons: 'Layering can get deep and harder to debug.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Decorator: add responsibilities dynamically.
abstract class Ticket {
  String description();
  double cost();
}

class BaseTicket implements Ticket {
  @override
  String description() => 'Standard ticket';

  @override
  double cost() => 12.0;
}

class SnackBundle implements Ticket {
  final Ticket ticket;
  SnackBundle(this.ticket);

  @override
  String description() => '\${ticket.description()} + Snack Bundle';

  @override
  double cost() => ticket.cost() + 5.0;
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Decorator: add responsibilities dynamically.
protocol Ticket {
  func description() -> String
  func cost() -> Double
}

struct BaseTicket: Ticket {
  func description() -> String { "Standard ticket" }
  func cost() -> Double { 12.0 }
}

final class SnackBundle: Ticket {
  private let ticket: any Ticket
  init(_ ticket: any Ticket) { self.ticket = ticket }

  func description() -> String { "(ticket.description()) + Snack Bundle" }
  func cost() -> Double { ticket.cost() + 5.0 }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Decorator: add responsibilities dynamically.
interface Ticket {
  fun description(): String
  fun cost(): Double
}

class BaseTicket : Ticket {
  override fun description() = "Standard ticket"
  override fun cost() = 12.0
}

class SnackBundle(private val ticket: Ticket) : Ticket {
  override fun description() = "\${ticket.description()} + Snack Bundle"
  override fun cost() = ticket.cost() + 5.0
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Builder',
      route: '/patterns/builder',
      category: 'Design Patterns',
      subtitle: 'Compose complex movies',
      conceptImage: 'https://refactoring.guru/images/patterns/content/builder/builder-en-2x.png',
      description:
          'Builder separates construction from representation. It makes complex object creation readable and flexible.',
      usage: 'Construct complex objects step by step with fluent APIs.',
      pros: 'This keeps creation flows readable.',
      cons: 'It adds extra classes for simple cases.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Builder: assemble complex objects step-by-step.
class MovieBuilder {
  String title = '';
  String genre = '';
  int year = 2000;

  MovieBuilder setTitle(String value) {
    title = value;
    return this;
  }

  MovieBuilder setGenre(String value) {
    genre = value;
    return this;
  }

  MovieBuilder setYear(int value) {
    year = value;
    return this;
  }

  MovieDraft build() => MovieDraft(title, genre, year);
}

class MovieDraft {
  final String title;
  final String genre;
  final int year;

  MovieDraft(this.title, this.genre, this.year);
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Builder: assemble complex objects step-by-step.
final class MovieBuilder {
  var title = ""
  var genre = ""
  var year = 2000

  @discardableResult
  func setTitle(_ value: String) -> MovieBuilder {
    title = value
    return self
  }

  @discardableResult
  func setGenre(_ value: String) -> MovieBuilder {
    genre = value
    return self
  }

  @discardableResult
  func setYear(_ value: Int) -> MovieBuilder {
    year = value
    return self
  }

  func build() -> MovieDraft {
    MovieDraft(title: title, genre: genre, year: year)
  }
}

struct MovieDraft {
  let title: String
  let genre: String
  let year: Int
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Builder: assemble complex objects step-by-step.
class MovieBuilder {
  var title = ""
  var genre = ""
  var year = 2000

  fun setTitle(value: String) = apply { title = value }
  fun setGenre(value: String) = apply { genre = value }
  fun setYear(value: Int) = apply { year = value }

  fun build() = MovieDraft(title, genre, year)
}

data class MovieDraft(val title: String, val genre: String, val year: Int)
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Adapter',
      route: '/patterns/adapter',
      category: 'Design Patterns',
      subtitle: 'Bridge legacy data',
      conceptImage: 'https://refactoring.guru/images/patterns/content/adapter/adapter-en-2x.png',
      description:
          'Adapter translates an incompatible interface into one the app expects. Legacy data becomes a Movie model.',
      usage: 'Map old APIs to new interfaces without rewriting them.',
      pros: 'This integrates legacy systems safely.',
      cons: 'It adds another layer to maintain.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Adapter: convert legacy data into a modern model.
class LegacyMovieData {
  final String name;
  final String type;
  final int release;

  LegacyMovieData(this.name, this.type, this.release);
}

class LegacyMovieAdapter {
  Movie adapt(LegacyMovieData legacy) {
    return Movie(
      id: 'legacy-\${legacy.name}',
      title: legacy.name,
      genre: legacy.type,
      year: legacy.release,
      rating: 4.0,
      director: 'Unknown',
    );
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Adapter: convert legacy data into a modern model.
struct LegacyMovieData {
  let name: String
  let type: String
  let release: Int
}

final class LegacyMovieAdapter {
  func adapt(_ legacy: LegacyMovieData) -> Movie {
    Movie(
      id: "legacy-\\(legacy.name)",
      title: legacy.name,
      genre: legacy.type,
      year: legacy.release,
      rating: 4.0,
      director: "Unknown"
    )
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Adapter: convert legacy data into a modern model.
data class LegacyMovieData(
  val name: String,
  val type: String,
  val release: Int
)

class LegacyMovieAdapter {
  fun adapt(legacy: LegacyMovieData): Movie {
    return Movie(
      id = "legacy-\${legacy.name}",
      title = legacy.name,
      genre = legacy.type,
      year = legacy.release,
      rating = 4.0,
      director = "Unknown"
    )
  }
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Proxy',
      route: '/patterns/proxy',
      category: 'Design Patterns',
      subtitle: 'Control API access',
      conceptImage: 'https://refactoring.guru/images/patterns/content/proxy/proxy-2x.png',
      description:
          'Proxy provides a controlled access point to a service. It can track or cache requests.',
      usage: 'Guard network calls or lazy-load data via a proxy.',
      pros: 'This enables access control and caching.',
      cons: 'It adds indirection overhead.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Proxy: control access to an expensive service.
class MovieApi {
  String fetch() => 'Remote movies loaded.';
}

class MovieApiProxy {
  final MovieApi _api = MovieApi();
  int requests = 0;

  String fetch() {
    requests++;
    return _api.fetch();
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Proxy: control access to an expensive service.
final class MovieApi {
  func fetch() -> String { "Remote movies loaded." }
}

final class MovieApiProxy {
  private let api = MovieApi()
  var requests = 0

  func fetch() -> String {
    requests += 1
    return api.fetch()
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Proxy: control access to an expensive service.
class MovieApi {
  fun fetch() = "Remote movies loaded."
}

class MovieApiProxy {
  private val api = MovieApi()
  var requests = 0

  fun fetch(): String {
    requests += 1
    return api.fetch()
  }
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Unit Test',
      route: '/testing/unit',
      category: 'Testing Concepts',
      subtitle: 'Test business logic',
      conceptImage: '',
      description:
          'Unit tests validate small pieces of logic in isolation. Here, we test an average rating calculator.',
      usage: 'Validate pure functions and services with fast tests.',
      pros: 'This gives fast, precise feedback.',
      cons: 'It does not verify UI behavior.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Unit test for pure business logic.
void main() {
  test('average rating', () {
    final calc = RatingCalculator();
    expect(calc.average([4.0, 5.0, 3.0]), 4.0);
  });
}

class RatingCalculator {
  double average(List<double> values) =>
      values.reduce((a, b) => a + b) / values.length;
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// Unit test for pure business logic.
import XCTest

final class RatingCalculatorTests: XCTestCase {
  func testAverageRating() {
    let calc = RatingCalculator()
    XCTAssertEqual(calc.average([4.0, 5.0, 3.0]), 4.0)
  }
}

struct RatingCalculator {
  func average(_ values: [Double]) -> Double {
    values.reduce(0, +) / Double(values.count)
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// Unit test for pure business logic.
import org.junit.Test
import org.junit.Assert.assertEquals

class RatingCalculatorTest {
  @Test
  fun averageRating() {
    val calc = RatingCalculator()
    assertEquals(4.0, calc.average(listOf(4.0, 5.0, 3.0)), 0.0)
  }
}

class RatingCalculator {
  fun average(values: List<Double>) =
    values.sum() / values.size
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'Widget Test',
      route: '/testing/widget',
      category: 'Testing Concepts',
      subtitle: 'Test UI interactions',
      conceptImage: '',
      description:
          'Widget tests validate UI behavior. We check that tapping a button updates its icon.',
      usage: 'Verify widget behavior with pumps and user actions.',
      pros: 'This catches UI regressions early.',
      cons: 'It runs slower than unit tests.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// Widget test validates UI interactions.
void main() {
  testWidgets('favorite button toggles', (tester) async {
    await tester.pumpWidget(const FavoriteButton());
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);

    await tester.tap(find.byType(IconButton));
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// UI test validates UI interactions.
import XCTest

final class FavoriteButtonTests: XCTestCase {
  func testFavoriteButtonToggles() {
    let app = XCUIApplication()
    app.launch()

    let button = app.buttons["favoriteButton"]
    XCTAssertTrue(button.exists)
    button.tap()

    XCTAssertTrue(app.images["favoriteFilled"].exists)
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// UI test validates UI interactions.
import androidx.test.espresso.Espresso.onView
import androidx.test.espresso.action.ViewActions.click
import androidx.test.espresso.assertion.ViewAssertions.matches
import androidx.test.espresso.matcher.ViewMatchers.isDisplayed
import androidx.test.espresso.matcher.ViewMatchers.withId
import org.junit.Test

class FavoriteButtonTest {
  @Test
  fun favoriteButtonToggles() {
    onView(withId(R.id.favoriteButton)).perform(click())
    onView(withId(R.id.favoriteFilled)).check(matches(isDisplayed()))
  }
}
''',
        ),
      ],
    ),
    ConceptItem(
      title: 'TDD Demo',
      route: '/testing/tdd',
      category: 'Testing Concepts',
      subtitle: 'Red-green-refactor',
      conceptImage: '',
      description:
          'Test-driven development uses a short feedback loop: write a failing test, implement, then refactor. This demo tracks rating points.',
      usage: 'Write a failing test before implementing each behavior.',
      pros: 'This improves design clarity and refactor safety.',
      cons: 'It can feel slower at first.',
      codeSamples: [
        CodeSample(
          language: ProgrammingLanguage.flutter,
          code: '''// TDD cycle: red -> green -> refactor.
void main() {
  test('adds rating points', () {
    final points = RatingPoints();
    expect(points.add(2), 2); // Red first
    expect(points.add(3), 5); // Green after implementation
  });
}

class RatingPoints {
  int _total = 0;
  int add(int value) => _total += value;
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.swift,
          code: '''// TDD cycle: red -> green -> refactor.
import XCTest

final class RatingPointsTests: XCTestCase {
  func testAddsRatingPoints() {
    let points = RatingPoints()
    XCTAssertEqual(points.add(2), 2) // Red first
    XCTAssertEqual(points.add(3), 5) // Green after implementation
  }
}

final class RatingPoints {
  private var total = 0
  func add(_ value: Int) -> Int {
    total += value
    return total
  }
}
''',
        ),
        CodeSample(
          language: ProgrammingLanguage.kotlin,
          code: '''// TDD cycle: red -> green -> refactor.
import org.junit.Test
import org.junit.Assert.assertEquals

class RatingPointsTest {
  @Test
  fun addsRatingPoints() {
    val points = RatingPoints()
    assertEquals(2, points.add(2)) // Red first
    assertEquals(5, points.add(3)) // Green after implementation
  }
}

class RatingPoints {
  private var total = 0
  fun add(value: Int): Int {
    total += value
    return total
  }
}
''',
        ),
      ],
    ),
  ];
}
