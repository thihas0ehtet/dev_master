import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class SolidIspScreen extends StatelessWidget {
  const SolidIspScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Interface Segregation: keep interfaces small.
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
      ProgrammingLanguage.swift: '''// Interface Segregation: keep interfaces small.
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
      ProgrammingLanguage.kotlin: '''// Interface Segregation: keep interfaces small.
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
    };

    final stream = MovieStream();
    final download = MovieDownload();

    return ConceptScaffold(
      title: 'Interface Segregation',
      description:
          'Clients shouldn’t be forced to depend on methods they don’t use. Split streaming and downloading into focused interfaces.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(stream.stream()),
              const SizedBox(height: 8),
              Text(download.download()),
            ],
          ),
        ),
      ],
    );
  }
}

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
