import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class PatternDecoratorScreen extends StatelessWidget {
  const PatternDecoratorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter:
          '''// Decorator: add responsibilities dynamically.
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
      ProgrammingLanguage.swift:
          '''// Decorator: add responsibilities dynamically.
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

  func description() -> String { "\$(ticket.description()) + Snack Bundle" }
  func cost() -> Double { ticket.cost() + 5.0 }
}
''',
      ProgrammingLanguage.kotlin:
          '''// Decorator: add responsibilities dynamically.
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
    };

    final ticket = SnackBundle(BaseTicket());

    return ConceptScaffold(
      title: 'Decorator',
      description:
          'Decorator wraps objects to add behavior. A SnackBundle decorates a ticket with extra perks and cost.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Text(
              '${ticket.description()} • ${ticket.cost().toStringAsFixed(2)}'),
        ),
      ],
    );
  }
}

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
  String description() => '${ticket.description()} + Snack Bundle';

  @override
  double cost() => ticket.cost() + 5.0;
}
