import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_level_up/services/rating_calculator.dart';

void main() {
  test('average rating returns correct value', () {
    final calc = RatingCalculator();
    expect(calc.average([4.0, 5.0, 3.0]), 4.0);
  });
}
