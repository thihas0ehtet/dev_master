import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/concept_item.dart';
import '../services/concept_catalog.dart';

final homeViewModelProvider = Provider<HomeViewModel>((ref) {
  return HomeViewModel();
});

class HomeViewModel {
  const HomeViewModel();

  List<ConceptItem> get concepts => ConceptCatalog.items;
}
