import 'dart:convert';

enum ExpenseCategory {
  fuel('fuel'),
  maintenance('maintenance'),
  repairs('repairs'),
  insurance('insurance'),
  registration('registration'),
  upgrades('upgrades'),
  miscellaneous('miscellaneous');

  const ExpenseCategory(this.value);

  final String value;

  static ExpenseCategory fromJson(String value) {
    return ExpenseCategory.values.firstWhere(
      (category) => category.value == value,
      orElse: () => ExpenseCategory.miscellaneous,
    );
  }
}

class VectrUser {
  const VectrUser({
    required this.id,
    required this.email,
    required this.isAdmin,
  });

  final String id;
  final String email;
  final bool isAdmin;

  factory VectrUser.fromJson(Map<String, dynamic> json) {
    return VectrUser(
      id: json['id'] as String,
      email: json['email'] as String,
      isAdmin: json['is_admin'] as bool? ?? false,
    );
  }
}

class AuthToken {
  const AuthToken({required this.accessToken, required this.tokenType});

  final String accessToken;
  final String tokenType;

  factory AuthToken.fromJson(Map<String, dynamic> json) {
    return AuthToken(
      accessToken: json['access_token'] as String,
      tokenType: json['token_type'] as String? ?? 'bearer',
    );
  }
}

class VectrCar {
  const VectrCar({
    required this.id,
    required this.userId,
    required this.make,
    required this.model,
    required this.year,
    required this.plateNumber,
    required this.purchasePrice,
    required this.purchaseDate,
    required this.mileage,
    this.vin,
    this.notes,
    this.coverObjectId,
  });

  final String id;
  final String userId;
  final String make;
  final String model;
  final int year;
  final String plateNumber;
  final String? vin;
  final String purchasePrice;
  final DateTime purchaseDate;
  final int mileage;
  final String? notes;
  final String? coverObjectId;

  String get displayName => '$year $make $model';

  factory VectrCar.fromJson(Map<String, dynamic> json) {
    return VectrCar(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      make: json['make'] as String,
      model: json['model'] as String,
      year: json['year'] as int,
      plateNumber: json['plate_number'] as String,
      vin: json['vin'] as String?,
      purchasePrice: _decimalString(json['purchase_price']),
      purchaseDate: DateTime.parse(json['purchase_date'] as String),
      mileage: json['mileage'] as int,
      notes: json['notes'] as String?,
      coverObjectId: json['cover_object_id'] as String?,
    );
  }
}

class CarPayload {
  const CarPayload({
    required this.make,
    required this.model,
    required this.year,
    required this.plateNumber,
    required this.purchasePrice,
    required this.purchaseDate,
    required this.mileage,
    this.vin,
    this.notes,
  });

  final String make;
  final String model;
  final int year;
  final String plateNumber;
  final String purchasePrice;
  final DateTime purchaseDate;
  final int mileage;
  final String? vin;
  final String? notes;

  Map<String, dynamic> toJson() {
    return {
      'make': make,
      'model': model,
      'year': year,
      'plate_number': plateNumber,
      'purchase_price': purchasePrice,
      'purchase_date': _dateString(purchaseDate),
      'mileage': mileage,
      if (vin != null && vin!.isNotEmpty) 'vin': vin,
      if (notes != null && notes!.isNotEmpty) 'notes': notes,
    };
  }
}

class VectrExpense {
  const VectrExpense({
    required this.id,
    required this.carId,
    required this.category,
    required this.title,
    required this.amount,
    required this.isPaid,
    required this.expenseDate,
    this.dueDate,
    this.notes,
    this.odometerReading,
  });

  final String id;
  final String carId;
  final ExpenseCategory category;
  final String title;
  final String amount;
  final bool isPaid;
  final DateTime? dueDate;
  final DateTime expenseDate;
  final String? notes;
  final int? odometerReading;

  factory VectrExpense.fromJson(Map<String, dynamic> json) {
    return VectrExpense(
      id: json['id'] as String,
      carId: json['car_id'] as String,
      category: ExpenseCategory.fromJson(json['category'] as String),
      title: json['title'] as String,
      amount: _decimalString(json['amount']),
      isPaid: json['is_paid'] as bool? ?? false,
      dueDate: _optionalDate(json['due_date'] as String?),
      expenseDate: DateTime.parse(json['expense_date'] as String),
      notes: json['notes'] as String?,
      odometerReading: json['odometer_reading'] as int?,
    );
  }
}

class ExpensePayload {
  const ExpensePayload({
    required this.carId,
    required this.category,
    required this.title,
    required this.amount,
    required this.expenseDate,
    required this.isPaid,
    this.dueDate,
    this.notes,
    this.odometerReading,
  });

  final String carId;
  final ExpenseCategory category;
  final String title;
  final String amount;
  final bool isPaid;
  final DateTime? dueDate;
  final DateTime expenseDate;
  final String? notes;
  final int? odometerReading;

  Map<String, dynamic> toJson() {
    return {
      'car_id': carId,
      'category': category.value,
      'title': title,
      'amount': amount,
      'is_paid': isPaid,
      'due_date': dueDate == null ? null : _dateString(dueDate!),
      'expense_date': _dateString(expenseDate),
      if (notes != null && notes!.isNotEmpty) 'notes': notes,
      if (odometerReading != null) 'odometer_reading': odometerReading,
    };
  }

  Map<String, dynamic> toUpdateJson() {
    final json = toJson()..remove('car_id');
    return json;
  }
}

class ExpenseFilters {
  const ExpenseFilters({
    this.carId,
    this.category,
    this.isPaid,
    this.expenseDateFrom,
    this.expenseDateTo,
    this.dueDateFrom,
    this.dueDateTo,
    this.query,
    this.offset = 0,
    this.limit = 20,
    this.sort = 'expense_date',
    this.order = 'desc',
  });

  final String? carId;
  final ExpenseCategory? category;
  final bool? isPaid;
  final DateTime? expenseDateFrom;
  final DateTime? expenseDateTo;
  final DateTime? dueDateFrom;
  final DateTime? dueDateTo;
  final String? query;
  final int offset;
  final int limit;
  final String sort;
  final String order;

  Map<String, String> toQueryParameters() {
    final parameters = <String, String>{
      'offset': offset.toString(),
      'limit': limit.toString(),
      'sort': sort,
      'order': order,
    };
    if (carId != null) parameters['car_id'] = carId!;
    if (category != null) parameters['category'] = category!.value;
    if (isPaid != null) parameters['is_paid'] = isPaid.toString();
    if (expenseDateFrom != null) {
      parameters['expense_date_from'] = _dateString(expenseDateFrom!);
    }
    if (expenseDateTo != null) {
      parameters['expense_date_to'] = _dateString(expenseDateTo!);
    }
    if (dueDateFrom != null) {
      parameters['due_date_from'] = _dateString(dueDateFrom!);
    }
    if (dueDateTo != null) {
      parameters['due_date_to'] = _dateString(dueDateTo!);
    }
    if (query != null && query!.isNotEmpty) parameters['q'] = query!;
    return parameters;
  }
}

class VectrAttachment {
  const VectrAttachment({
    required this.id,
    required this.expenseId,
    required this.glassObjectId,
    required this.checksum,
    required this.size,
    this.filename,
    this.contentType,
  });

  final String id;
  final String expenseId;
  final String glassObjectId;
  final String checksum;
  final int size;
  final String? filename;
  final String? contentType;

  factory VectrAttachment.fromJson(Map<String, dynamic> json) {
    return VectrAttachment(
      id: json['id'] as String,
      expenseId: json['expense_id'] as String,
      glassObjectId: json['glass_object_id'] as String,
      checksum: json['checksum'] as String,
      size: json['size'] as int,
      filename: json['filename'] as String?,
      contentType: json['content_type'] as String?,
    );
  }
}

class TotalPerCar {
  const TotalPerCar({
    required this.carId,
    required this.make,
    required this.model,
    required this.totalExpenses,
  });

  final String carId;
  final String make;
  final String model;
  final String totalExpenses;

  factory TotalPerCar.fromJson(Map<String, dynamic> json) {
    return TotalPerCar(
      carId: json['car_id'] as String,
      make: json['make'] as String,
      model: json['model'] as String,
      totalExpenses: _decimalString(json['total_expenses']),
    );
  }
}

class MonthlySpending {
  const MonthlySpending({required this.month, required this.total});

  final DateTime month;
  final String total;

  factory MonthlySpending.fromJson(Map<String, dynamic> json) {
    return MonthlySpending(
      month: DateTime.parse(json['month'] as String),
      total: _decimalString(json['total']),
    );
  }
}

class CategoryBreakdown {
  const CategoryBreakdown({required this.category, required this.total});

  final ExpenseCategory category;
  final String total;

  factory CategoryBreakdown.fromJson(Map<String, dynamic> json) {
    return CategoryBreakdown(
      category: ExpenseCategory.fromJson(json['category'] as String),
      total: _decimalString(json['total']),
    );
  }
}

class PaidUnpaidTotals {
  const PaidUnpaidTotals({required this.paidTotal, required this.unpaidTotal});

  final String paidTotal;
  final String unpaidTotal;

  factory PaidUnpaidTotals.fromJson(Map<String, dynamic> json) {
    return PaidUnpaidTotals(
      paidTotal: _decimalString(json['paid_total']),
      unpaidTotal: _decimalString(json['unpaid_total']),
    );
  }
}

class CostPerKm {
  const CostPerKm({
    required this.carId,
    required this.make,
    required this.model,
    required this.mileage,
    required this.totalExpenses,
    required this.costPerKm,
  });

  final String carId;
  final String make;
  final String model;
  final int mileage;
  final String totalExpenses;
  final String costPerKm;

  factory CostPerKm.fromJson(Map<String, dynamic> json) {
    return CostPerKm(
      carId: json['car_id'] as String,
      make: json['make'] as String,
      model: json['model'] as String,
      mileage: json['mileage'] as int,
      totalExpenses: _decimalString(json['total_expenses']),
      costPerKm: _decimalString(json['cost_per_km']),
    );
  }
}

class AnalyticsSnapshot {
  const AnalyticsSnapshot({
    required this.totalsPerCar,
    required this.monthlySpending,
    required this.categoryBreakdown,
    required this.paidUnpaidTotals,
    required this.costPerKm,
  });

  final List<TotalPerCar> totalsPerCar;
  final List<MonthlySpending> monthlySpending;
  final List<CategoryBreakdown> categoryBreakdown;
  final PaidUnpaidTotals paidUnpaidTotals;
  final List<CostPerKm> costPerKm;
}

Object? jsonDecodeObject(String body) {
  if (body.isEmpty) return null;
  return jsonDecode(body);
}

String _decimalString(Object? value) {
  if (value == null) return '0.00';
  return value.toString();
}

DateTime? _optionalDate(String? value) {
  if (value == null) return null;
  return DateTime.parse(value);
}

String _dateString(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '${date.year}-$month-$day';
}
