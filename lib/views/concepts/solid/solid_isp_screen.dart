import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class SolidIspScreen extends StatelessWidget {
  const SolidIspScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final stream = MovieStream();
    final download = MovieDownload();

    return ConceptScaffold(
      title: 'Interface Segregation',
      sections: [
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
