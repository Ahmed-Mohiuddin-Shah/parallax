import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parallax/configs/constants/colors.dart';
import 'package:parallax/configs/constants/parallax_tokens.dart';
import 'package:parallax/configs/utils/utils.dart';
import 'package:parallax/core/auth/auth_cubit.dart';
import 'package:parallax/features/vectr/application/vectr_cubits.dart';
import 'package:parallax/features/vectr/data/vectr_models.dart';
import 'package:parallax/features/vectr/data/vectr_repositories.dart';
import 'package:parallax/routes/app_routes.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _AuthScreen(mode: _AuthMode.signIn);
  }
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _AuthScreen(mode: _AuthMode.register);
  }
}

enum _AuthMode { signIn, register }

class _AuthScreen extends StatefulWidget {
  const _AuthScreen({required this.mode});

  final _AuthMode mode;

  @override
  State<_AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<_AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool get _isRegister => widget.mode == _AuthMode.register;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCompact = XUtils.isCompactLayout(context);
    final title = _isRegister ? 'create account' : 'sign in';
    final subtitle = _isRegister
        ? 'Create a Parallax account for VECTR vehicle expenses.'
        : 'Use your Parallax account to track cars, receipts, and costs.';

    return BlocListener<AuthCubit, AuthState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == AuthStatus.authenticated) {
          context.go(AppRoutes.vectr);
        }
      },
      child: Container(
        color: isCompact
            ? AppColors.mobileBackground
            : AppColors.lightBackground,
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(isCompact ? 24 : 48),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 980),
              child: isCompact
                  ? _authForm(context, title, subtitle, isCompact)
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: _AuthHero(title: title, subtitle: subtitle),
                        ),
                        const SizedBox(width: 56),
                        SizedBox(
                          width: 380,
                          child: _authForm(context, title, subtitle, isCompact),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _authForm(
    BuildContext context,
    String title,
    String subtitle,
    bool isCompact,
  ) {
    final textColor = isCompact
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final secondaryColor = isCompact
        ? AppColors.mobileTextSecondary
        : AppColors.textSecondaryLight;

    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isLoading = state.status == AuthStatus.authenticating;
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isCompact) ...[
                Text(
                  title,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 34,
                    fontWeight: FontWeight.w200,
                    fontFamily: ParallaxTokens.fontFamily,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: secondaryColor,
                    fontSize: 14,
                    fontFamily: ParallaxTokens.fontFamily,
                  ),
                ),
                const SizedBox(height: 28),
              ],
              _VectrTextField(
                controller: _emailController,
                label: 'EMAIL',
                keyboardType: TextInputType.emailAddress,
                isDark: isCompact,
                validator: (value) {
                  if (value == null || !value.contains('@')) {
                    return 'Enter a valid email.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              _VectrTextField(
                controller: _passwordController,
                label: 'PASSWORD',
                obscureText: true,
                isDark: isCompact,
                validator: (value) {
                  if (value == null || value.length < 8) {
                    return 'Password must be at least 8 characters.';
                  }
                  return null;
                },
              ),
              if (state.status == AuthStatus.failure &&
                  state.errorMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  state.errorMessage!,
                  style: const TextStyle(
                    color: AppColors.accentOrange,
                    fontSize: 12,
                    fontFamily: ParallaxTokens.fontFamily,
                  ),
                ),
              ],
              const SizedBox(height: 22),
              _VectrButton(
                label: isLoading
                    ? 'PLEASE WAIT'
                    : _isRegister
                    ? 'CREATE ACCOUNT'
                    : 'SIGN IN',
                isDark: isCompact,
                onPressed: isLoading ? null : _submit,
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: isLoading
                    ? null
                    : () => context.go(
                        _isRegister ? AppRoutes.signIn : AppRoutes.register,
                      ),
                child: Text(
                  _isRegister
                      ? 'Already have an account? Sign in'
                      : 'Need an account? Register',
                  style: TextStyle(
                    color: secondaryColor,
                    fontFamily: ParallaxTokens.fontFamily,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final cubit = context.read<AuthCubit>();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (_isRegister) {
      cubit.register(email: email, password: password);
    } else {
      cubit.login(email: email, password: password);
    }
  }
}

class _AuthHero extends StatelessWidget {
  const _AuthHero({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 72,
          height: 6,
          decoration: const BoxDecoration(gradient: AppColors.accentGradient),
        ),
        const SizedBox(height: 28),
        Text(
          title,
          style: const TextStyle(
            fontSize: 54,
            fontWeight: FontWeight.w200,
            fontFamily: ParallaxTokens.fontFamily,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          subtitle,
          style: const TextStyle(
            color: AppColors.textSecondaryLight,
            fontSize: 16,
            fontFamily: ParallaxTokens.fontFamily,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 36),
        const Text(
          'VECTR keeps vehicle costs, receipts, and maintenance timelines tied to your Parallax account.',
          style: TextStyle(
            color: AppColors.textSecondaryLight,
            fontSize: 13,
            fontFamily: ParallaxTokens.fontFamily,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class VectrDashboardScreen extends StatelessWidget {
  const VectrDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthRequired(child: _VectrDashboardBody());
  }
}

class AuthRequired extends StatelessWidget {
  const AuthRequired({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state.status == AuthStatus.initial ||
            state.status == AuthStatus.restoring) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.isAuthenticated) return child;

        final isCompact = XUtils.isCompactLayout(context);
        return Container(
          color: isCompact
              ? AppColors.mobileBackground
              : AppColors.lightBackground,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'sign in required',
                    style: TextStyle(
                      color: isCompact
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimaryLight,
                      fontSize: 32,
                      fontWeight: FontWeight.w200,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Sign in to access your Parallax account and VECTR data.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isCompact
                          ? AppColors.mobileTextSecondary
                          : AppColors.textSecondaryLight,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                  const SizedBox(height: 22),
                  _VectrButton(
                    label: 'SIGN IN',
                    isDark: isCompact,
                    onPressed: () => context.go(AppRoutes.signIn),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _VectrDashboardBody extends StatefulWidget {
  const _VectrDashboardBody();

  @override
  State<_VectrDashboardBody> createState() => _VectrDashboardBodyState();
}

class _VectrDashboardBodyState extends State<_VectrDashboardBody> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<VectrDashboardCubit>().load();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCompact = XUtils.isCompactLayout(context);
    return BlocBuilder<VectrDashboardCubit, VectrDashboardState>(
      builder: (context, state) {
        if (state.status == VectrLoadStatus.loading && state.cars.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return Container(
          color: isCompact
              ? AppColors.mobileBackground
              : AppColors.lightBackground,
          child: RefreshIndicator(
            onRefresh: () => context.read<VectrDashboardCubit>().load(),
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                isCompact ? 20 : 48,
                isCompact ? 24 : 28,
                isCompact ? 20 : 48,
                32,
              ),
              children: [
                _DashboardHeader(isCompact: isCompact),
                if (state.status == VectrLoadStatus.failure &&
                    state.errorMessage != null)
                  _ErrorBanner(message: state.errorMessage!, isDark: isCompact),
                const SizedBox(height: 20),
                _AnalyticsPanel(state: state, isCompact: isCompact),
                const SizedBox(height: 24),
                _CarsPanel(cars: state.cars, isCompact: isCompact),
                const SizedBox(height: 24),
                _ExpenseFiltersBar(
                  cars: state.cars,
                  filters: state.filters,
                  searchController: _searchController,
                  isCompact: isCompact,
                  onApply: _applyFilters,
                ),
                const SizedBox(height: 12),
                _ExpensesPanel(
                  cars: state.cars,
                  expenses: state.expenses,
                  isCompact: isCompact,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _applyFilters({String? carId, ExpenseCategory? category, bool? isPaid}) {
    context.read<VectrDashboardCubit>().load(
      filters: ExpenseFilters(
        carId: carId,
        category: category,
        isPaid: isPaid,
        query: _searchController.text.trim(),
        limit: 100,
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({required this.isCompact});

  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final color = isCompact
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'vectr',
              style: TextStyle(
                color: color,
                fontSize: isCompact ? 40 : 44,
                fontWeight: FontWeight.w200,
                fontFamily: ParallaxTokens.fontFamily,
              ),
            ),
            Text(
              'Vehicle expenses, receipts, and ownership cost analytics.',
              style: TextStyle(
                color: isCompact
                    ? AppColors.mobileTextSecondary
                    : AppColors.textSecondaryLight,
                fontFamily: ParallaxTokens.fontFamily,
              ),
            ),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _VectrButton(
              label: 'ADD CAR',
              isDark: isCompact,
              onPressed: () => _showCarForm(context),
            ),
            _VectrButton(
              label: 'ADD EXPENSE',
              isDark: isCompact,
              onPressed: () => _showExpenseForm(context),
            ),
            _VectrButton(
              label: 'LOG OUT',
              isDark: isCompact,
              secondary: true,
              onPressed: () => context.read<AuthCubit>().logout(),
            ),
          ],
        ),
      ],
    );
  }
}

class _AnalyticsPanel extends StatelessWidget {
  const _AnalyticsPanel({required this.state, required this.isCompact});

  final VectrDashboardState state;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final analytics = state.analytics;
    final total =
        analytics?.totalsPerCar.fold<double>(
          0,
          (value, item) => value + _money(item.totalExpenses),
        ) ??
        0;
    final paid = analytics?.paidUnpaidTotals.paidTotal ?? '0.00';
    final unpaid = analytics?.paidUnpaidTotals.unpaidTotal ?? '0.00';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(label: 'analytics', isDark: isCompact),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = isCompact
                ? constraints.maxWidth
                : (constraints.maxWidth - 36) / 4;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _MetricCard(
                  label: 'CARS',
                  value: state.cars.length.toString(),
                  isDark: isCompact,
                  width: cardWidth,
                ),
                _MetricCard(
                  label: 'TOTAL SPEND',
                  value: _formatMoney(total.toStringAsFixed(2)),
                  isDark: isCompact,
                  width: cardWidth,
                ),
                _MetricCard(
                  label: 'PAID',
                  value: _formatMoney(paid),
                  isDark: isCompact,
                  width: cardWidth,
                ),
                _MetricCard(
                  label: 'UNPAID',
                  value: _formatMoney(unpaid),
                  isDark: isCompact,
                  width: cardWidth,
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final panelWidth = isCompact
                ? constraints.maxWidth
                : (constraints.maxWidth - 12) / 2;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _MiniListCard(
                  title: 'monthly spending',
                  width: panelWidth,
                  isDark: isCompact,
                  rows:
                      analytics?.monthlySpending
                          .take(6)
                          .map(
                            (item) => (
                              _monthLabel(item.month),
                              _formatMoney(item.total),
                            ),
                          )
                          .toList() ??
                      const [],
                ),
                _MiniListCard(
                  title: 'category breakdown',
                  width: panelWidth,
                  isDark: isCompact,
                  rows:
                      analytics?.categoryBreakdown
                          .map(
                            (item) =>
                                (item.category.value, _formatMoney(item.total)),
                          )
                          .toList() ??
                      const [],
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _CarsPanel extends StatelessWidget {
  const _CarsPanel({required this.cars, required this.isCompact});

  final List<VectrCar> cars;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(label: 'cars', isDark: isCompact),
        const SizedBox(height: 12),
        if (cars.isEmpty)
          _EmptyCard(
            message:
                'No cars yet. Add your first vehicle to start tracking costs.',
            isDark: isCompact,
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final width = isCompact
                  ? constraints.maxWidth
                  : (constraints.maxWidth - 24) / 3;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: cars
                    .map(
                      (car) => _CarTile(
                        car: car,
                        width: width,
                        isDark: isCompact,
                        onTap: () => context.go(AppRoutes.vectrCar(car.id)),
                      ),
                    )
                    .toList(),
              );
            },
          ),
      ],
    );
  }
}

class _ExpenseFiltersBar extends StatefulWidget {
  const _ExpenseFiltersBar({
    required this.cars,
    required this.filters,
    required this.searchController,
    required this.isCompact,
    required this.onApply,
  });

  final List<VectrCar> cars;
  final ExpenseFilters filters;
  final TextEditingController searchController;
  final bool isCompact;
  final void Function({String? carId, ExpenseCategory? category, bool? isPaid})
  onApply;

  @override
  State<_ExpenseFiltersBar> createState() => _ExpenseFiltersBarState();
}

class _ExpenseFiltersBarState extends State<_ExpenseFiltersBar> {
  String? _carId;
  ExpenseCategory? _category;
  bool? _isPaid;

  @override
  void initState() {
    super.initState();
    _carId = widget.filters.carId;
    _category = widget.filters.category;
    _isPaid = widget.filters.isPaid;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(label: 'expenses', isDark: widget.isCompact),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: widget.isCompact ? double.infinity : 220,
              child: DropdownButtonFormField<String?>(
                initialValue: _carId,
                decoration: _inputDecoration('CAR', widget.isCompact),
                dropdownColor: widget.isCompact
                    ? AppColors.mobileSurface
                    : Colors.white,
                items: [
                  const DropdownMenuItem<String?>(
                    value: null,
                    child: Text('All cars'),
                  ),
                  ...widget.cars.map(
                    (car) => DropdownMenuItem<String?>(
                      value: car.id,
                      child: Text(car.displayName),
                    ),
                  ),
                ],
                onChanged: (value) => setState(() => _carId = value),
              ),
            ),
            SizedBox(
              width: widget.isCompact ? double.infinity : 220,
              child: DropdownButtonFormField<ExpenseCategory?>(
                initialValue: _category,
                decoration: _inputDecoration('CATEGORY', widget.isCompact),
                dropdownColor: widget.isCompact
                    ? AppColors.mobileSurface
                    : Colors.white,
                items: [
                  const DropdownMenuItem<ExpenseCategory?>(
                    value: null,
                    child: Text('All categories'),
                  ),
                  ...ExpenseCategory.values.map(
                    (category) => DropdownMenuItem<ExpenseCategory?>(
                      value: category,
                      child: Text(category.value),
                    ),
                  ),
                ],
                onChanged: (value) => setState(() => _category = value),
              ),
            ),
            SizedBox(
              width: widget.isCompact ? double.infinity : 180,
              child: DropdownButtonFormField<bool?>(
                initialValue: _isPaid,
                decoration: _inputDecoration('STATUS', widget.isCompact),
                dropdownColor: widget.isCompact
                    ? AppColors.mobileSurface
                    : Colors.white,
                items: const [
                  DropdownMenuItem<bool?>(value: null, child: Text('All')),
                  DropdownMenuItem<bool?>(value: true, child: Text('Paid')),
                  DropdownMenuItem<bool?>(value: false, child: Text('Unpaid')),
                ],
                onChanged: (value) => setState(() => _isPaid = value),
              ),
            ),
            SizedBox(
              width: widget.isCompact ? double.infinity : 260,
              child: _VectrTextField(
                controller: widget.searchController,
                label: 'SEARCH',
                isDark: widget.isCompact,
                onFieldSubmitted: (_) => widget.onApply(
                  carId: _carId,
                  category: _category,
                  isPaid: _isPaid,
                ),
              ),
            ),
            _VectrButton(
              label: 'APPLY',
              isDark: widget.isCompact,
              onPressed: () => widget.onApply(
                carId: _carId,
                category: _category,
                isPaid: _isPaid,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ExpensesPanel extends StatelessWidget {
  const _ExpensesPanel({
    required this.cars,
    required this.expenses,
    required this.isCompact,
  });

  final List<VectrCar> cars;
  final List<VectrExpense> expenses;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    if (expenses.isEmpty) {
      return _EmptyCard(
        message: 'No expenses match the current filters.',
        isDark: isCompact,
      );
    }

    final carsById = {for (final car in cars) car.id: car};
    return Column(
      children: expenses
          .map(
            (expense) => _ExpenseTile(
              expense: expense,
              car: carsById[expense.carId],
              isDark: isCompact,
              onTap: () => context.go(AppRoutes.vectrExpense(expense.id)),
            ),
          )
          .toList(),
    );
  }
}

class VectrCarDetailScreen extends StatelessWidget {
  const VectrCarDetailScreen({super.key, required this.carId});

  final String carId;

  @override
  Widget build(BuildContext context) {
    return AuthRequired(child: _CarDetailBody(carId: carId));
  }
}

class _CarDetailBody extends StatefulWidget {
  const _CarDetailBody({required this.carId});

  final String carId;

  @override
  State<_CarDetailBody> createState() => _CarDetailBodyState();
}

class _CarDetailBodyState extends State<_CarDetailBody> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<CarDetailCubit>().load(widget.carId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isCompact = XUtils.isCompactLayout(context);
    return BlocConsumer<CarDetailCubit, CarDetailState>(
      listenWhen: (previous, current) =>
          previous.downloadedPath != current.downloadedPath &&
          current.downloadedPath != null,
      listener: (context, state) {
        _showMessage(context, 'Saved to ${state.downloadedPath}');
      },
      builder: (context, state) {
        final car = state.car;
        if (state.status == VectrLoadStatus.loading && car == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == VectrLoadStatus.failure && car == null) {
          return _ErrorPage(
            message: state.errorMessage ?? 'Unable to load car.',
          );
        }

        return Container(
          color: isCompact
              ? AppColors.mobileBackground
              : AppColors.lightBackground,
          child: ListView(
            padding: EdgeInsets.all(isCompact ? 20 : 48),
            children: [
              _DetailHeader(
                title: car?.displayName ?? 'car',
                subtitle: car?.plateNumber ?? '',
                isCompact: isCompact,
                onBack: () => context.go(AppRoutes.vectr),
              ),
              const SizedBox(height: 18),
              if (car != null) _CarDetailCard(car: car, isCompact: isCompact),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _VectrButton(
                    label: 'EDIT',
                    isDark: isCompact,
                    onPressed: car == null
                        ? null
                        : () => _showCarForm(context, existing: car),
                  ),
                  _VectrButton(
                    label: 'UPLOAD COVER',
                    isDark: isCompact,
                    onPressed: car == null
                        ? null
                        : () => _pickCover(context, car.id),
                  ),
                  _VectrButton(
                    label: 'DOWNLOAD COVER',
                    isDark: isCompact,
                    secondary: true,
                    onPressed: car?.coverObjectId == null
                        ? null
                        : () => context.read<CarDetailCubit>().downloadCover(
                            car!.id,
                          ),
                  ),
                  _VectrButton(
                    label: 'DELETE',
                    isDark: isCompact,
                    secondary: true,
                    onPressed: car == null
                        ? null
                        : () => _deleteCar(context, car.id),
                  ),
                  _VectrButton(
                    label: 'ADD EXPENSE',
                    isDark: isCompact,
                    onPressed: car == null
                        ? null
                        : () =>
                              _showExpenseForm(context, preferredCarId: car.id),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              _SectionTitle(label: 'expenses', isDark: isCompact),
              const SizedBox(height: 12),
              _ExpensesPanel(
                cars: car == null ? const [] : [car],
                expenses: state.expenses,
                isCompact: isCompact,
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickCover(BuildContext context, String carId) async {
    final isPublic = await _confirmIsPublic(context);
    if (!context.mounted || isPublic == null) return;
    final picked = await _pickFileBytes();
    if (!context.mounted || picked == null) return;
    await context.read<CarDetailCubit>().uploadCover(
      carId,
      picked.bytes,
      picked.filename,
      isPublic: isPublic,
    );
  }

  Future<void> _deleteCar(BuildContext context, String carId) async {
    final confirm = await _confirm(
      context,
      'Delete this car and its expenses?',
    );
    if (!context.mounted || !confirm) return;
    await context.read<CarDetailCubit>().deleteCar(carId);
    if (context.mounted) context.go(AppRoutes.vectr);
  }
}

class VectrExpenseDetailScreen extends StatelessWidget {
  const VectrExpenseDetailScreen({super.key, required this.expenseId});

  final String expenseId;

  @override
  Widget build(BuildContext context) {
    return AuthRequired(child: _ExpenseDetailBody(expenseId: expenseId));
  }
}

class _ExpenseDetailBody extends StatefulWidget {
  const _ExpenseDetailBody({required this.expenseId});

  final String expenseId;

  @override
  State<_ExpenseDetailBody> createState() => _ExpenseDetailBodyState();
}

class _ExpenseDetailBodyState extends State<_ExpenseDetailBody> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<ExpenseDetailCubit>().load(widget.expenseId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isCompact = XUtils.isCompactLayout(context);
    return BlocConsumer<ExpenseDetailCubit, ExpenseDetailState>(
      listenWhen: (previous, current) =>
          previous.downloadedPath != current.downloadedPath &&
          current.downloadedPath != null,
      listener: (context, state) {
        _showMessage(context, 'Saved to ${state.downloadedPath}');
      },
      builder: (context, state) {
        final expense = state.expense;
        if (state.status == VectrLoadStatus.loading && expense == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == VectrLoadStatus.failure && expense == null) {
          return _ErrorPage(
            message: state.errorMessage ?? 'Unable to load expense.',
          );
        }

        return Container(
          color: isCompact
              ? AppColors.mobileBackground
              : AppColors.lightBackground,
          child: ListView(
            padding: EdgeInsets.all(isCompact ? 20 : 48),
            children: [
              _DetailHeader(
                title: expense?.title ?? 'expense',
                subtitle: expense == null
                    ? ''
                    : '${expense.category.value} · ${_formatMoney(expense.amount)}',
                isCompact: isCompact,
                onBack: () => context.go(AppRoutes.vectr),
              ),
              const SizedBox(height: 18),
              if (expense != null)
                _ExpenseDetailCard(expense: expense, isCompact: isCompact),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _VectrButton(
                    label: 'EDIT',
                    isDark: isCompact,
                    onPressed: expense == null
                        ? null
                        : () => _showExpenseForm(context, existing: expense),
                  ),
                  _VectrButton(
                    label: 'UPLOAD ATTACHMENT',
                    isDark: isCompact,
                    onPressed: expense == null
                        ? null
                        : () => _pickAttachment(context, expense.id),
                  ),
                  _VectrButton(
                    label: 'DOWNLOAD LAST ATTACHMENT',
                    isDark: isCompact,
                    secondary: true,
                    onPressed: state.lastAttachment == null
                        ? null
                        : () => context
                              .read<ExpenseDetailCubit>()
                              .downloadLastAttachment(),
                  ),
                  _VectrButton(
                    label: 'DELETE',
                    isDark: isCompact,
                    secondary: true,
                    onPressed: expense == null
                        ? null
                        : () => _deleteExpense(context, expense.id),
                  ),
                ],
              ),
              if (state.lastAttachment != null) ...[
                const SizedBox(height: 24),
                _AttachmentCard(
                  attachment: state.lastAttachment!,
                  isDark: isCompact,
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickAttachment(BuildContext context, String expenseId) async {
    final isPublic = await _confirmIsPublic(context);
    if (!context.mounted || isPublic == null) return;
    final picked = await _pickFileBytes();
    if (!context.mounted || picked == null) return;
    await context.read<ExpenseDetailCubit>().uploadAttachment(
      expenseId,
      picked.bytes,
      picked.filename,
      isPublic: isPublic,
    );
  }

  Future<void> _deleteExpense(BuildContext context, String expenseId) async {
    final confirm = await _confirm(context, 'Delete this expense?');
    if (!context.mounted || !confirm) return;
    await context.read<ExpenseDetailCubit>().deleteExpense(expenseId);
    if (context.mounted) context.go(AppRoutes.vectr);
  }
}

class _CarDetailCard extends StatelessWidget {
  const _CarDetailCard({required this.car, required this.isCompact});

  final VectrCar car;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return _PanelCard(
      isDark: isCompact,
      child: Wrap(
        spacing: 28,
        runSpacing: 14,
        children: [
          _DetailFact(label: 'MAKE', value: car.make, isDark: isCompact),
          _DetailFact(label: 'MODEL', value: car.model, isDark: isCompact),
          _DetailFact(
            label: 'YEAR',
            value: car.year.toString(),
            isDark: isCompact,
          ),
          _DetailFact(
            label: 'PLATE',
            value: car.plateNumber,
            isDark: isCompact,
          ),
          _DetailFact(
            label: 'VIN',
            value: car.vin ?? 'none',
            isDark: isCompact,
          ),
          _DetailFact(
            label: 'PURCHASE',
            value: _formatMoney(car.purchasePrice),
            isDark: isCompact,
          ),
          _DetailFact(
            label: 'DATE',
            value: _dateLabel(car.purchaseDate),
            isDark: isCompact,
          ),
          _DetailFact(
            label: 'MILEAGE',
            value: '${car.mileage} km',
            isDark: isCompact,
          ),
          _DetailFact(
            label: 'COVER',
            value: car.coverObjectId == null ? 'not uploaded' : 'uploaded',
            isDark: isCompact,
          ),
          if (car.notes != null)
            _DetailFact(label: 'NOTES', value: car.notes!, isDark: isCompact),
        ],
      ),
    );
  }
}

class _ExpenseDetailCard extends StatelessWidget {
  const _ExpenseDetailCard({required this.expense, required this.isCompact});

  final VectrExpense expense;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return _PanelCard(
      isDark: isCompact,
      child: Wrap(
        spacing: 28,
        runSpacing: 14,
        children: [
          _DetailFact(
            label: 'CATEGORY',
            value: expense.category.value,
            isDark: isCompact,
          ),
          _DetailFact(
            label: 'AMOUNT',
            value: _formatMoney(expense.amount),
            isDark: isCompact,
          ),
          _DetailFact(
            label: 'STATUS',
            value: expense.isPaid ? 'paid' : 'unpaid',
            isDark: isCompact,
          ),
          _DetailFact(
            label: 'DATE',
            value: _dateLabel(expense.expenseDate),
            isDark: isCompact,
          ),
          _DetailFact(
            label: 'DUE',
            value: expense.dueDate == null
                ? 'none'
                : _dateLabel(expense.dueDate!),
            isDark: isCompact,
          ),
          _DetailFact(
            label: 'ODOMETER',
            value: expense.odometerReading?.toString() ?? 'none',
            isDark: isCompact,
          ),
          if (expense.notes != null)
            _DetailFact(
              label: 'NOTES',
              value: expense.notes!,
              isDark: isCompact,
            ),
        ],
      ),
    );
  }
}

class _AttachmentCard extends StatelessWidget {
  const _AttachmentCard({required this.attachment, required this.isDark});

  final VectrAttachment attachment;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return _PanelCard(
      isDark: isDark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(label: 'last uploaded attachment', isDark: isDark),
          const SizedBox(height: 12),
          _DetailFact(
            label: 'FILE',
            value: attachment.filename ?? attachment.id,
            isDark: isDark,
          ),
          const SizedBox(height: 8),
          _DetailFact(
            label: 'SIZE',
            value: '${attachment.size} bytes',
            isDark: isDark,
          ),
          const SizedBox(height: 8),
          _DetailFact(
            label: 'CHECKSUM',
            value: attachment.checksum,
            isDark: isDark,
          ),
        ],
      ),
    );
  }
}

class _DetailHeader extends StatelessWidget {
  const _DetailHeader({
    required this.title,
    required this.subtitle,
    required this.isCompact,
    required this.onBack,
  });

  final String title;
  final String subtitle;
  final bool isCompact;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final color = isCompact
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton.icon(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back),
          label: const Text('BACK TO VECTR'),
        ),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: isCompact ? 34 : 42,
            fontWeight: FontWeight.w200,
            fontFamily: ParallaxTokens.fontFamily,
          ),
        ),
        if (subtitle.isNotEmpty)
          Text(
            subtitle,
            style: TextStyle(
              color: isCompact
                  ? AppColors.mobileTextSecondary
                  : AppColors.textSecondaryLight,
              fontFamily: ParallaxTokens.fontFamily,
            ),
          ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.isDark,
    required this.width,
  });

  final String label;
  final String value;
  final bool isDark;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: _PanelCard(
        isDark: isDark,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isDark
                    ? AppColors.mobileTextSecondary
                    : AppColors.textSecondaryLight,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.7,
                fontFamily: ParallaxTokens.fontFamily,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
                fontSize: 24,
                fontWeight: FontWeight.w300,
                fontFamily: ParallaxTokens.fontFamily,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniListCard extends StatelessWidget {
  const _MiniListCard({
    required this.title,
    required this.rows,
    required this.width,
    required this.isDark,
  });

  final String title;
  final List<(String, String)> rows;
  final double width;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: _PanelCard(
        isDark: isDark,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionTitle(label: title, isDark: isDark, small: true),
            const SizedBox(height: 8),
            if (rows.isEmpty)
              Text(
                'No data yet.',
                style: TextStyle(
                  color: isDark
                      ? AppColors.mobileTextSecondary
                      : AppColors.textSecondaryLight,
                  fontFamily: ParallaxTokens.fontFamily,
                ),
              )
            else
              ...rows.map(
                (row) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          row.$1,
                          style: TextStyle(
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                            fontFamily: ParallaxTokens.fontFamily,
                          ),
                        ),
                      ),
                      Text(
                        row.$2,
                        style: TextStyle(
                          color: isDark
                              ? AppColors.mobileTextSecondary
                              : AppColors.textSecondaryLight,
                          fontFamily: ParallaxTokens.fontFamily,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CarTile extends StatelessWidget {
  const _CarTile({
    required this.car,
    required this.width,
    required this.isDark,
    required this.onTap,
  });

  final VectrCar car;
  final double width;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = isDark
        ? AppColors.mobileDivider
        : const Color(0xFFE4E4E4);
    final surfaceColor = isDark ? AppColors.mobileSurface : Colors.white;
    final textColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final secondaryColor = isDark
        ? AppColors.mobileTextSecondary
        : AppColors.textSecondaryLight;

    return SizedBox(
      width: width,
      child: Material(
        color: surfaceColor,
        child: InkWell(
          onTap: onTap,
          child: DecoratedBox(
            decoration: BoxDecoration(border: Border.all(color: borderColor)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _CarCoverPhoto(
                  car: car,
                  isDark: isDark,
                  height: isDark ? 168 : 156,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        car.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          fontFamily: ParallaxTokens.fontFamily,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${car.plateNumber} · ${car.mileage} km',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: secondaryColor,
                          fontSize: 12,
                          fontFamily: ParallaxTokens.fontFamily,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _formatMoney(car.purchasePrice),
                        style: const TextStyle(
                          color: AppColors.accentPink,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          fontFamily: ParallaxTokens.fontFamily,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CarCoverPhoto extends StatefulWidget {
  const _CarCoverPhoto({
    required this.car,
    required this.isDark,
    required this.height,
  });

  final VectrCar car;
  final bool isDark;
  final double height;

  @override
  State<_CarCoverPhoto> createState() => _CarCoverPhotoState();
}

class _CarCoverPhotoState extends State<_CarCoverPhoto> {
  late final Future<Uint8List?> _coverFuture;

  @override
  void initState() {
    super.initState();
    _coverFuture = widget.car.coverObjectId == null
        ? Future<Uint8List?>.value(null)
        : context.read<CarsRepository>().fetchCoverBytes(widget.car.id);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: FutureBuilder<Uint8List?>(
        future: _coverFuture,
        builder: (context, snapshot) {
          if (widget.car.coverObjectId == null) {
            return _CarCoverPlaceholder(isDark: widget.isDark);
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return _CarCoverPlaceholder(
              isDark: widget.isDark,
              child: const Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            );
          }

          final bytes = snapshot.data;
          if (bytes == null || bytes.isEmpty) {
            return _CarCoverPlaceholder(isDark: widget.isDark);
          }

          return Image.memory(
            bytes,
            fit: BoxFit.cover,
            gaplessPlayback: true,
            errorBuilder: (_, _, _) =>
                _CarCoverPlaceholder(isDark: widget.isDark),
          );
        },
      ),
    );
  }
}

class _CarCoverPlaceholder extends StatelessWidget {
  const _CarCoverPlaceholder({required this.isDark, this.child});

  final bool isDark;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  AppColors.mobileSurface,
                  const Color(0xFF252525),
                  AppColors.mobileBackground,
                ]
              : [
                  const Color(0xFFF7F7F7),
                  const Color(0xFFEFEFEF),
                  Colors.white,
                ],
        ),
      ),
      child:
          child ??
          Center(
            child: Icon(
              Icons.directions_car_filled_outlined,
              size: 42,
              color: isDark
                  ? AppColors.mobileTextSecondary
                  : AppColors.textSecondaryLight,
            ),
          ),
    );
  }
}

class _ExpenseTile extends StatelessWidget {
  const _ExpenseTile({
    required this.expense,
    required this.car,
    required this.isDark,
    required this.onTap,
  });

  final VectrExpense expense;
  final VectrCar? car;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        child: _PanelCard(
          isDark: isDark,
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      expense.title,
                      style: TextStyle(
                        color: isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight,
                        fontSize: 17,
                        fontFamily: ParallaxTokens.fontFamily,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${car?.displayName ?? 'Unknown car'} · ${expense.category.value} · ${_dateLabel(expense.expenseDate)}',
                      style: TextStyle(
                        color: isDark
                            ? AppColors.mobileTextSecondary
                            : AppColors.textSecondaryLight,
                        fontSize: 12,
                        fontFamily: ParallaxTokens.fontFamily,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _formatMoney(expense.amount),
                    style: TextStyle(
                      color: isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimaryLight,
                      fontWeight: FontWeight.w600,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                  Text(
                    expense.isPaid ? 'paid' : 'unpaid',
                    style: TextStyle(
                      color: expense.isPaid
                          ? AppColors.accentPink
                          : AppColors.accentOrange,
                      fontSize: 12,
                      fontFamily: ParallaxTokens.fontFamily,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PanelCard extends StatelessWidget {
  const _PanelCard({required this.child, required this.isDark});

  final Widget child;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.mobileSurface : Colors.white,
        border: Border.all(
          color: isDark ? AppColors.mobileDivider : const Color(0xFFE4E4E4),
        ),
      ),
      child: child,
    );
  }
}

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.message, required this.isDark});

  final String message;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return _PanelCard(
      isDark: isDark,
      child: Text(
        message,
        style: TextStyle(
          color: isDark
              ? AppColors.mobileTextSecondary
              : AppColors.textSecondaryLight,
          fontFamily: ParallaxTokens.fontFamily,
        ),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.isDark});

  final String message;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(12),
      color: AppColors.accentOrange.withValues(alpha: 0.14),
      child: Text(
        message,
        style: TextStyle(
          color: isDark
              ? AppColors.textPrimaryDark
              : AppColors.textPrimaryLight,
          fontFamily: ParallaxTokens.fontFamily,
        ),
      ),
    );
  }
}

class _ErrorPage extends StatelessWidget {
  const _ErrorPage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final isCompact = XUtils.isCompactLayout(context);
    return Container(
      color: isCompact ? AppColors.mobileBackground : AppColors.lightBackground,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isCompact
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
              fontFamily: ParallaxTokens.fontFamily,
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailFact extends StatelessWidget {
  const _DetailFact({
    required this.label,
    required this.value,
    required this.isDark,
  });

  final String label;
  final String value;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isDark
                  ? AppColors.mobileTextSecondary
                  : AppColors.textSecondaryLight,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.7,
              fontFamily: ParallaxTokens.fontFamily,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
              fontFamily: ParallaxTokens.fontFamily,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.label,
    required this.isDark,
    this.small = false,
  });

  final String label;
  final bool isDark;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        fontSize: small ? 16 : 24,
        fontWeight: FontWeight.w300,
        fontFamily: ParallaxTokens.fontFamily,
      ),
    );
  }
}

class _VectrTextField extends StatelessWidget {
  const _VectrTextField({
    required this.controller,
    required this.label,
    required this.isDark,
    this.keyboardType,
    this.obscureText = false,
    this.validator,
    this.onFieldSubmitted,
  });

  final TextEditingController controller;
  final String label;
  final bool isDark;
  final TextInputType? keyboardType;
  final bool obscureText;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
      onFieldSubmitted: onFieldSubmitted,
      style: TextStyle(
        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        fontFamily: ParallaxTokens.fontFamily,
      ),
      decoration: _inputDecoration(label, isDark),
    );
  }
}

class _VectrButton extends StatelessWidget {
  const _VectrButton({
    required this.label,
    required this.onPressed,
    required this.isDark,
    this.secondary = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isDark;
  final bool secondary;

  @override
  Widget build(BuildContext context) {
    final foreground = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: secondary ? foreground : Colors.white,
        backgroundColor: secondary ? Colors.transparent : AppColors.accentPink,
        disabledForegroundColor: isDark
            ? AppColors.textInactiveDark
            : AppColors.textInactiveLight,
        side: BorderSide(
          color: secondary
              ? (isDark ? AppColors.mobileDivider : const Color(0xFFCCCCCC))
              : AppColors.accentPink,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
          fontFamily: ParallaxTokens.fontFamily,
        ),
      ),
    );
  }
}

InputDecoration _inputDecoration(String label, bool isDark) {
  return InputDecoration(
    labelText: label,
    labelStyle: TextStyle(
      color: isDark
          ? AppColors.mobileTextSecondary
          : AppColors.textSecondaryLight,
      fontSize: 11,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
      fontFamily: ParallaxTokens.fontFamily,
    ),
    filled: true,
    fillColor: isDark ? AppColors.mobileSurface : Colors.white,
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(
        color: isDark ? AppColors.mobileDivider : const Color(0xFFCCCCCC),
      ),
    ),
    focusedBorder: const OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: AppColors.accentPink),
    ),
    errorBorder: const OutlineInputBorder(
      borderRadius: BorderRadius.zero,
      borderSide: BorderSide(color: AppColors.accentOrange),
    ),
  );
}

Future<void> _showCarForm(BuildContext context, {VectrCar? existing}) async {
  final result = await showDialog<Map<String, dynamic>>(
    context: context,
    builder: (_) => _CarFormDialog(existing: existing),
  );
  if (!context.mounted || result == null) return;

  if (existing == null) {
    await context.read<VectrDashboardCubit>().createCar(
      CarPayload(
        make: result['make'] as String,
        model: result['model'] as String,
        year: result['year'] as int,
        plateNumber: result['plate_number'] as String,
        purchasePrice: result['purchase_price'] as String,
        purchaseDate: result['purchase_date'] as DateTime,
        mileage: result['mileage'] as int,
        vin: result['vin'] as String?,
        notes: result['notes'] as String?,
      ),
    );
  } else {
    await context.read<CarDetailCubit>().updateCar(existing.id, {
      'make': result['make'],
      'model': result['model'],
      'year': result['year'],
      'plate_number': result['plate_number'],
      'purchase_price': result['purchase_price'],
      'purchase_date': _dateBody(result['purchase_date'] as DateTime),
      'mileage': result['mileage'],
      'vin': result['vin'],
      'notes': result['notes'],
    });
  }
}

Future<void> _showExpenseForm(
  BuildContext context, {
  String? preferredCarId,
  VectrExpense? existing,
}) async {
  final dashboardCubit = _maybeRead<VectrDashboardCubit>(context);
  final carDetailCubit = _maybeRead<CarDetailCubit>(context);
  final cars =
      dashboardCubit?.state.cars ??
      [if (carDetailCubit?.state.car != null) carDetailCubit!.state.car!];
  if (existing == null && cars.isEmpty && preferredCarId == null) {
    _showMessage(context, 'Create a car before adding an expense.');
    return;
  }

  final result = await showDialog<Map<String, dynamic>>(
    context: context,
    builder: (_) => _ExpenseFormDialog(
      cars: cars,
      preferredCarId: preferredCarId,
      existing: existing,
    ),
  );
  if (!context.mounted || result == null) return;

  final payload = ExpensePayload(
    carId: result['car_id'] as String,
    category: result['category'] as ExpenseCategory,
    title: result['title'] as String,
    amount: result['amount'] as String,
    isPaid: result['is_paid'] as bool,
    dueDate: result['due_date'] as DateTime?,
    expenseDate: result['expense_date'] as DateTime,
    notes: result['notes'] as String?,
    odometerReading: result['odometer_reading'] as int?,
  );

  if (existing == null) {
    if (dashboardCubit != null) {
      await dashboardCubit.createExpense(payload);
    } else if (carDetailCubit != null) {
      await carDetailCubit.createExpense(payload);
    } else {
      _showMessage(context, 'Return to VECTR dashboard to add this expense.');
    }
  } else {
    await context.read<ExpenseDetailCubit>().updateExpense(
      existing.id,
      payload.toUpdateJson(),
    );
  }
}

T? _maybeRead<T extends Object>(BuildContext context) {
  try {
    return context.read<T>();
  } catch (_) {
    return null;
  }
}

class _CarFormDialog extends StatefulWidget {
  const _CarFormDialog({this.existing});

  final VectrCar? existing;

  @override
  State<_CarFormDialog> createState() => _CarFormDialogState();
}

class _CarFormDialogState extends State<_CarFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _make;
  late final TextEditingController _model;
  late final TextEditingController _year;
  late final TextEditingController _plate;
  late final TextEditingController _vin;
  late final TextEditingController _price;
  late final TextEditingController _date;
  late final TextEditingController _mileage;
  late final TextEditingController _notes;

  @override
  void initState() {
    super.initState();
    final car = widget.existing;
    _make = TextEditingController(text: car?.make ?? '');
    _model = TextEditingController(text: car?.model ?? '');
    _year = TextEditingController(text: car?.year.toString() ?? '');
    _plate = TextEditingController(text: car?.plateNumber ?? '');
    _vin = TextEditingController(text: car?.vin ?? '');
    _price = TextEditingController(text: car?.purchasePrice ?? '');
    _date = TextEditingController(
      text: car == null
          ? _dateBody(DateTime.now())
          : _dateBody(car.purchaseDate),
    );
    _mileage = TextEditingController(text: car?.mileage.toString() ?? '');
    _notes = TextEditingController(text: car?.notes ?? '');
  }

  @override
  void dispose() {
    _make.dispose();
    _model.dispose();
    _year.dispose();
    _plate.dispose();
    _vin.dispose();
    _price.dispose();
    _date.dispose();
    _mileage.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCompact = XUtils.isCompactLayout(context);
    return AlertDialog(
      backgroundColor: isCompact ? AppColors.mobileSurface : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      title: _SectionTitle(
        label: widget.existing == null ? 'add car' : 'edit car',
        isDark: isCompact,
      ),
      content: SizedBox(
        width: 520,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _dialogField(_make, 'MAKE', isCompact),
                _dialogField(_model, 'MODEL', isCompact),
                _dialogField(_year, 'YEAR', isCompact, number: true),
                _dialogField(_plate, 'PLATE NUMBER', isCompact),
                _dialogField(_vin, 'VIN', isCompact, required: false),
                _dialogField(_price, 'PURCHASE PRICE', isCompact, number: true),
                _dialogField(_date, 'PURCHASE DATE YYYY-MM-DD', isCompact),
                _dialogField(_mileage, 'MILEAGE', isCompact, number: true),
                SizedBox(
                  width: 520,
                  child: _VectrTextField(
                    controller: _notes,
                    label: 'NOTES',
                    isDark: isCompact,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('CANCEL'),
        ),
        TextButton(onPressed: _submit, child: const Text('SAVE')),
      ],
    );
  }

  Widget _dialogField(
    TextEditingController controller,
    String label,
    bool isCompact, {
    bool required = true,
    bool number = false,
  }) {
    return SizedBox(
      width: 250,
      child: _VectrTextField(
        controller: controller,
        label: label,
        isDark: isCompact,
        keyboardType: number ? TextInputType.number : null,
        validator: (value) {
          if (required && (value == null || value.trim().isEmpty)) {
            return 'Required';
          }
          return null;
        },
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final purchaseDate = DateTime.tryParse(_date.text.trim());
    if (purchaseDate == null) return;
    Navigator.pop(context, {
      'make': _make.text.trim(),
      'model': _model.text.trim(),
      'year': int.parse(_year.text.trim()),
      'plate_number': _plate.text.trim(),
      'vin': _emptyToNull(_vin.text),
      'purchase_price': _price.text.trim(),
      'purchase_date': purchaseDate,
      'mileage': int.parse(_mileage.text.trim()),
      'notes': _emptyToNull(_notes.text),
    });
  }
}

class _ExpenseFormDialog extends StatefulWidget {
  const _ExpenseFormDialog({
    required this.cars,
    this.preferredCarId,
    this.existing,
  });

  final List<VectrCar> cars;
  final String? preferredCarId;
  final VectrExpense? existing;

  @override
  State<_ExpenseFormDialog> createState() => _ExpenseFormDialogState();
}

class _ExpenseFormDialogState extends State<_ExpenseFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _carId;
  late ExpenseCategory _category;
  late bool _isPaid;
  late final TextEditingController _title;
  late final TextEditingController _amount;
  late final TextEditingController _dueDate;
  late final TextEditingController _expenseDate;
  late final TextEditingController _notes;
  late final TextEditingController _odometer;

  @override
  void initState() {
    super.initState();
    final expense = widget.existing;
    _carId = expense?.carId ?? widget.preferredCarId ?? widget.cars.first.id;
    _category = expense?.category ?? ExpenseCategory.maintenance;
    _isPaid = expense?.isPaid ?? false;
    _title = TextEditingController(text: expense?.title ?? '');
    _amount = TextEditingController(text: expense?.amount ?? '');
    _dueDate = TextEditingController(
      text: expense?.dueDate == null ? '' : _dateBody(expense!.dueDate!),
    );
    _expenseDate = TextEditingController(
      text: expense == null
          ? _dateBody(DateTime.now())
          : _dateBody(expense.expenseDate),
    );
    _notes = TextEditingController(text: expense?.notes ?? '');
    _odometer = TextEditingController(
      text: expense?.odometerReading?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _title.dispose();
    _amount.dispose();
    _dueDate.dispose();
    _expenseDate.dispose();
    _notes.dispose();
    _odometer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCompact = XUtils.isCompactLayout(context);
    return AlertDialog(
      backgroundColor: isCompact ? AppColors.mobileSurface : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      title: _SectionTitle(
        label: widget.existing == null ? 'add expense' : 'edit expense',
        isDark: isCompact,
      ),
      content: SizedBox(
        width: 560,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                SizedBox(
                  width: 260,
                  child: DropdownButtonFormField<String>(
                    initialValue: _carId,
                    decoration: _inputDecoration('CAR', isCompact),
                    dropdownColor: isCompact
                        ? AppColors.mobileSurface
                        : Colors.white,
                    items: widget.cars.isEmpty
                        ? [
                            DropdownMenuItem<String>(
                              value: _carId,
                              child: Text(_carId),
                            ),
                          ]
                        : widget.cars
                              .map(
                                (car) => DropdownMenuItem<String>(
                                  value: car.id,
                                  child: Text(car.displayName),
                                ),
                              )
                              .toList(),
                    onChanged: widget.existing == null
                        ? (value) => setState(() => _carId = value ?? _carId)
                        : null,
                  ),
                ),
                SizedBox(
                  width: 260,
                  child: DropdownButtonFormField<ExpenseCategory>(
                    initialValue: _category,
                    decoration: _inputDecoration('CATEGORY', isCompact),
                    dropdownColor: isCompact
                        ? AppColors.mobileSurface
                        : Colors.white,
                    items: ExpenseCategory.values
                        .map(
                          (category) => DropdownMenuItem(
                            value: category,
                            child: Text(category.value),
                          ),
                        )
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _category = value ?? _category),
                  ),
                ),
                _dialogField(_title, 'TITLE', isCompact),
                _dialogField(_amount, 'AMOUNT', isCompact, number: true),
                _dialogField(
                  _expenseDate,
                  'EXPENSE DATE YYYY-MM-DD',
                  isCompact,
                ),
                _dialogField(
                  _dueDate,
                  'DUE DATE YYYY-MM-DD',
                  isCompact,
                  required: false,
                ),
                _dialogField(
                  _odometer,
                  'ODOMETER',
                  isCompact,
                  required: false,
                  number: true,
                ),
                SizedBox(
                  width: 260,
                  child: SwitchListTile(
                    value: _isPaid,
                    onChanged: (value) => setState(() => _isPaid = value),
                    title: Text(
                      'Paid',
                      style: TextStyle(
                        color: isCompact
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight,
                        fontFamily: ParallaxTokens.fontFamily,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 532,
                  child: _VectrTextField(
                    controller: _notes,
                    label: 'NOTES',
                    isDark: isCompact,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('CANCEL'),
        ),
        TextButton(onPressed: _submit, child: const Text('SAVE')),
      ],
    );
  }

  Widget _dialogField(
    TextEditingController controller,
    String label,
    bool isCompact, {
    bool required = true,
    bool number = false,
  }) {
    return SizedBox(
      width: 260,
      child: _VectrTextField(
        controller: controller,
        label: label,
        isDark: isCompact,
        keyboardType: number ? TextInputType.number : null,
        validator: (value) {
          if (required && (value == null || value.trim().isEmpty)) {
            return 'Required';
          }
          return null;
        },
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final expenseDate = DateTime.tryParse(_expenseDate.text.trim());
    final dueDate = _dueDate.text.trim().isEmpty
        ? null
        : DateTime.tryParse(_dueDate.text.trim());
    if (expenseDate == null) return;
    Navigator.pop(context, {
      'car_id': _carId,
      'category': _category,
      'title': _title.text.trim(),
      'amount': _amount.text.trim(),
      'is_paid': _isPaid,
      'due_date': dueDate,
      'expense_date': expenseDate,
      'notes': _emptyToNull(_notes.text),
      'odometer_reading': _odometer.text.trim().isEmpty
          ? null
          : int.parse(_odometer.text.trim()),
    });
  }
}

class _PickedFile {
  const _PickedFile({required this.bytes, required this.filename});

  final Uint8List bytes;
  final String filename;
}

Future<bool?> _confirmIsPublic(BuildContext context) async {
  var isPublic = false;
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
            title: const Text('Upload options'),
            content: SwitchListTile(
              value: isPublic,
              onChanged: (value) => setState(() => isPublic = value),
              title: const Text('Make public'),
              subtitle: const Text(
                'Expose via the shared public PRISM for direct GLASS download.',
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('CANCEL'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('CONTINUE'),
              ),
            ],
          );
        },
      );
    },
  );
  if (result != true) return null;
  return isPublic;
}

Future<_PickedFile?> _pickFileBytes() async {
  final result = await FilePicker.pickFiles(withData: true);
  final file = result?.files.single;
  if (file == null) return null;

  final bytes = file.bytes ?? await File(file.path!).readAsBytes();
  return _PickedFile(bytes: bytes, filename: file.name);
}

Future<bool> _confirm(BuildContext context, String message) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      title: const Text('Confirm'),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('CANCEL'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('DELETE'),
        ),
      ],
    ),
  );
  return result ?? false;
}

void _showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

String? _emptyToNull(String value) {
  final trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

String _formatMoney(String value) => '\$$value';

double _money(String value) => double.tryParse(value) ?? 0;

String _dateBody(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '${date.year}-$month-$day';
}

String _dateLabel(DateTime date) => _dateBody(date);

String _monthLabel(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  return '${date.year}-$month';
}
