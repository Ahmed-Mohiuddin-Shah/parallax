abstract class ApiRoutes {
  static const String music = '/music';

  static const String auth = '/api/auth';
  static const String vectr = '/api/vectr';

  static const String authRegister = '$auth/register';
  static const String authLogin = '$auth/login';
  static const String authPrismRefresh = '$auth/prism/refresh';

  static const String vectrCars = '$vectr/cars';
  static const String vectrExpenses = '$vectr/expenses';
  static const String vectrAttachments = '$vectr/attachments';
  static const String vectrAnalyticsTotalsPerCar =
      '$vectr/analytics/totals-per-car';
  static const String vectrAnalyticsMonthlySpending =
      '$vectr/analytics/monthly-spending';
  static const String vectrAnalyticsCategoryBreakdown =
      '$vectr/analytics/category-breakdown';
  static const String vectrAnalyticsPaidUnpaid = '$vectr/analytics/paid-unpaid';
  static const String vectrAnalyticsCostPerKm = '$vectr/analytics/cost-per-km';
}
