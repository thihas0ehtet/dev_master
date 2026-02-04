class RatingCalculator {
  double average(List<double> values) =>
      values.reduce((a, b) => a + b) / values.length;
}
