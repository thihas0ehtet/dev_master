import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class PatternDecoratorScreen extends StatelessWidget {
  const PatternDecoratorScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final ticket = SnackBundle(BaseTicket());

    return ConceptScaffold(
      title: 'Decorator',
      sections: [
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
