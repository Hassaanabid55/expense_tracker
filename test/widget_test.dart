import 'package:expense_tracker/models/expense.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('each expense gets its own ID', () {
    Expense make() => Expense(
        title: 'Pizza', amount: 9.99, date: DateTime(2024, 3, 7), category: Category.food);
    expect(make().ID, isNot(make().ID));
  });

  test('formattedDate uses month/day/year', () {
    final e = Expense(
        title: 'Flight', amount: 199.99, date: DateTime(2024, 3, 7), category: Category.travel);
    expect(e.formattedDate, '3/7/2024');
  });

  test('every category has an icon', () {
    for (final c in Category.values) {
      expect(categoryIcons[c], isNotNull, reason: c.name);
    }
  });
}
