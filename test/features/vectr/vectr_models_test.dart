import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/features/vectr/data/vectr_models.dart';

void main() {
  group('VECTR models', () {
    test('parses car decimals as strings', () {
      final car = VectrCar.fromJson({
        'id': '65d82a73-6d02-4f1f-a56c-f3e9f92ae786',
        'user_id': '9a4a2a69-3c5f-4c3b-90e9-54d5b3a2b3f1',
        'make': 'Toyota',
        'model': 'Supra',
        'year': 1998,
        'plate_number': 'ABC-123',
        'vin': null,
        'purchase_price': 45000.00,
        'purchase_date': '2024-01-15',
        'mileage': 82000,
        'notes': null,
        'cover_object_id': null,
      });

      expect(car.displayName, '1998 Toyota Supra');
      expect(car.purchasePrice, '45000.0');
      expect(car.purchaseDate, DateTime(2024, 1, 15));
    });

    test('builds expense filter query parameters', () {
      final filters = ExpenseFilters(
        carId: 'car-id',
        category: ExpenseCategory.maintenance,
        isPaid: true,
        expenseDateFrom: DateTime(2024, 3, 1),
        query: 'oil',
        offset: 20,
        limit: 50,
        sort: 'amount',
        order: 'asc',
      );

      expect(filters.toQueryParameters(), {
        'offset': '20',
        'limit': '50',
        'sort': 'amount',
        'order': 'asc',
        'car_id': 'car-id',
        'category': 'maintenance',
        'is_paid': 'true',
        'expense_date_from': '2024-03-01',
        'q': 'oil',
      });
    });
  });
}
