import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parallax/core/api/parallax_api_exception.dart';
import 'package:parallax/features/vectr/data/vectr_models.dart';
import 'package:parallax/features/vectr/data/vectr_repositories.dart';

enum VectrLoadStatus { initial, loading, loaded, failure }

class VectrDashboardState {
  const VectrDashboardState({
    required this.status,
    this.cars = const [],
    this.expenses = const [],
    this.analytics,
    this.filters = const ExpenseFilters(),
    this.errorMessage,
  });

  const VectrDashboardState.initial() : this(status: VectrLoadStatus.initial);

  final VectrLoadStatus status;
  final List<VectrCar> cars;
  final List<VectrExpense> expenses;
  final AnalyticsSnapshot? analytics;
  final ExpenseFilters filters;
  final String? errorMessage;

  VectrDashboardState copyWith({
    VectrLoadStatus? status,
    List<VectrCar>? cars,
    List<VectrExpense>? expenses,
    AnalyticsSnapshot? analytics,
    ExpenseFilters? filters,
    String? errorMessage,
  }) {
    return VectrDashboardState(
      status: status ?? this.status,
      cars: cars ?? this.cars,
      expenses: expenses ?? this.expenses,
      analytics: analytics ?? this.analytics,
      filters: filters ?? this.filters,
      errorMessage: errorMessage,
    );
  }
}

class VectrDashboardCubit extends Cubit<VectrDashboardState> {
  VectrDashboardCubit({
    required CarsRepository carsRepository,
    required ExpensesRepository expensesRepository,
    required AnalyticsRepository analyticsRepository,
  }) : _carsRepository = carsRepository,
       _expensesRepository = expensesRepository,
       _analyticsRepository = analyticsRepository,
       super(const VectrDashboardState.initial());

  final CarsRepository _carsRepository;
  final ExpensesRepository _expensesRepository;
  final AnalyticsRepository _analyticsRepository;

  Future<void> load({ExpenseFilters? filters}) async {
    final nextFilters = filters ?? state.filters;
    emit(state.copyWith(status: VectrLoadStatus.loading, filters: nextFilters));
    try {
      final cars = await _carsRepository.listCars();
      final expenses = await _expensesRepository.listExpenses(nextFilters);
      final analytics = await _analyticsRepository.snapshot(
        carId: nextFilters.carId,
      );
      emit(
        state.copyWith(
          status: VectrLoadStatus.loaded,
          cars: cars,
          expenses: expenses,
          analytics: analytics,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: VectrLoadStatus.failure,
          errorMessage: _messageFor(error),
        ),
      );
    }
  }

  Future<void> createCar(CarPayload payload) async {
    await _carsRepository.createCar(payload);
    await load();
  }

  Future<void> createExpense(ExpensePayload payload) async {
    await _expensesRepository.createExpense(payload);
    await load();
  }

  Future<void> deleteExpense(String expenseId) async {
    await _expensesRepository.deleteExpense(expenseId);
    await load();
  }
}

class CarDetailState {
  const CarDetailState({
    required this.status,
    this.car,
    this.expenses = const [],
    this.downloadedPath,
    this.errorMessage,
  });

  const CarDetailState.initial() : this(status: VectrLoadStatus.initial);

  final VectrLoadStatus status;
  final VectrCar? car;
  final List<VectrExpense> expenses;
  final String? downloadedPath;
  final String? errorMessage;

  CarDetailState copyWith({
    VectrLoadStatus? status,
    VectrCar? car,
    List<VectrExpense>? expenses,
    String? downloadedPath,
    String? errorMessage,
  }) {
    return CarDetailState(
      status: status ?? this.status,
      car: car ?? this.car,
      expenses: expenses ?? this.expenses,
      downloadedPath: downloadedPath,
      errorMessage: errorMessage,
    );
  }
}

class CarDetailCubit extends Cubit<CarDetailState> {
  CarDetailCubit({
    required CarsRepository carsRepository,
    required ExpensesRepository expensesRepository,
  }) : _carsRepository = carsRepository,
       _expensesRepository = expensesRepository,
       super(const CarDetailState.initial());

  final CarsRepository _carsRepository;
  final ExpensesRepository _expensesRepository;

  Future<void> load(String carId) async {
    emit(state.copyWith(status: VectrLoadStatus.loading));
    try {
      final car = await _carsRepository.getCar(carId);
      final expenses = await _expensesRepository.listExpenses(
        ExpenseFilters(carId: carId, limit: 100),
      );
      emit(
        state.copyWith(
          status: VectrLoadStatus.loaded,
          car: car,
          expenses: expenses,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: VectrLoadStatus.failure,
          errorMessage: _messageFor(error),
        ),
      );
    }
  }

  Future<void> updateCar(String carId, Map<String, dynamic> fields) async {
    await _carsRepository.updateCar(carId, fields);
    await load(carId);
  }

  Future<void> createExpense(ExpensePayload payload) async {
    await _expensesRepository.createExpense(payload);
    await load(payload.carId);
  }

  Future<void> deleteCar(String carId) => _carsRepository.deleteCar(carId);

  Future<void> uploadCover(
    String carId,
    Uint8List bytes,
    String filename, {
    bool isPublic = false,
  }) async {
    await _carsRepository.uploadCover(
      carId: carId,
      bytes: bytes,
      filename: filename,
      isPublic: isPublic,
    );
    await load(carId);
  }

  Future<void> downloadCover(String carId) async {
    final path = await _carsRepository.downloadCover(carId);
    emit(state.copyWith(downloadedPath: path));
  }
}

class ExpenseDetailState {
  const ExpenseDetailState({
    required this.status,
    this.expense,
    this.lastAttachment,
    this.downloadedPath,
    this.errorMessage,
  });

  const ExpenseDetailState.initial() : this(status: VectrLoadStatus.initial);

  final VectrLoadStatus status;
  final VectrExpense? expense;
  final VectrAttachment? lastAttachment;
  final String? downloadedPath;
  final String? errorMessage;

  ExpenseDetailState copyWith({
    VectrLoadStatus? status,
    VectrExpense? expense,
    VectrAttachment? lastAttachment,
    String? downloadedPath,
    String? errorMessage,
  }) {
    return ExpenseDetailState(
      status: status ?? this.status,
      expense: expense ?? this.expense,
      lastAttachment: lastAttachment ?? this.lastAttachment,
      downloadedPath: downloadedPath,
      errorMessage: errorMessage,
    );
  }
}

class ExpenseDetailCubit extends Cubit<ExpenseDetailState> {
  ExpenseDetailCubit(this._expensesRepository)
    : super(const ExpenseDetailState.initial());

  final ExpensesRepository _expensesRepository;

  Future<void> load(String expenseId) async {
    emit(state.copyWith(status: VectrLoadStatus.loading));
    try {
      final expense = await _expensesRepository.getExpense(expenseId);
      emit(state.copyWith(status: VectrLoadStatus.loaded, expense: expense));
    } catch (error) {
      emit(
        state.copyWith(
          status: VectrLoadStatus.failure,
          errorMessage: _messageFor(error),
        ),
      );
    }
  }

  Future<void> updateExpense(
    String expenseId,
    Map<String, dynamic> fields,
  ) async {
    await _expensesRepository.updateExpense(expenseId, fields);
    await load(expenseId);
  }

  Future<void> deleteExpense(String expenseId) {
    return _expensesRepository.deleteExpense(expenseId);
  }

  Future<void> uploadAttachment(
    String expenseId,
    Uint8List bytes,
    String filename, {
    bool isPublic = false,
  }) async {
    final result = await _expensesRepository.uploadAttachment(
      expenseId: expenseId,
      bytes: bytes,
      filename: filename,
      isPublic: isPublic,
    );
    final attachment = VectrAttachment.fromJson(result.attachmentJson);
    emit(state.copyWith(lastAttachment: attachment));
  }

  Future<void> downloadLastAttachment() async {
    final attachment = state.lastAttachment;
    if (attachment == null) return;
    final path = await _expensesRepository.downloadAttachment(attachment);
    emit(state.copyWith(downloadedPath: path));
  }
}

String _messageFor(Object error) {
  if (error is ParallaxApiException) return error.message;
  return error.toString();
}
