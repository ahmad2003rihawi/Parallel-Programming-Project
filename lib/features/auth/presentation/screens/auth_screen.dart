import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routing/app_router.gr.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/widgets/app_text_button.dart';
import '../../../../core/widgets/booking_text_field.dart';
import '../../../../core/widgets/box_widget.dart';
import '../../../../core/widgets/custom_floating_nav_bar.dart';
import '../../../../core/widgets/custom_floating_nav_bar_enum.dart';
import '../bloc/auth_cubit.dart';
import '../bloc/auth_state.dart';

@RoutePage()
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  int _selectedTab = 0;

  final TextEditingController _emailPhoneSigninController =
      TextEditingController();
  final TextEditingController _passwordSigninController =
      TextEditingController();

  final TextEditingController _fNameSignupController = TextEditingController();
  final TextEditingController _lNameSignupController = TextEditingController();
  final TextEditingController _emailSignupController = TextEditingController();
  final TextEditingController _passwordSignupController =
      TextEditingController();

  @override
  void dispose() {
    _emailPhoneSigninController.dispose();
    _passwordSigninController.dispose();
    _fNameSignupController.dispose();
    _lNameSignupController.dispose();
    _emailSignupController.dispose();
    _passwordSignupController.dispose();
    super.dispose();
  }

  void _submit() {
    final authCubit = context.read<AuthCubit>();

    if (_selectedTab == 0) {
      final email = _emailPhoneSigninController.text.trim();
      final password = _passwordSigninController.text;

      if (email.isEmpty || password.isEmpty) {
        _showSnackBar('يرجى إدخال البريد الإلكتروني وكلمة المرور');
        return;
      }

      authCubit.login(email: email, password: password);
    } else {
      final firstName = _fNameSignupController.text.trim();
      final lastName = _lNameSignupController.text.trim();
      final fullName = '$firstName $lastName'.trim();
      final email = _emailSignupController.text.trim();
      final password = _passwordSignupController.text;

      if (firstName.isEmpty || email.isEmpty || password.isEmpty) {
        _showSnackBar('يرجى تعبئة الاسم والبريد الإلكتروني وكلمة المرور');
        return;
      }

      authCubit.register(fullName: fullName, email: email, password: password);
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? Colors.red.shade700 : AppColors.secondary,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.error && state.errorMessage != null) {
          _showSnackBar(state.errorMessage!, isError: true);
        } else if (state.status == AuthStatus.authenticated) {
          context.router.replaceAll([
            MainShellRoute(children: [const HomeRoute()]),
          ]);
        }
      },
      builder: (context, state) {
        final isLoading = state.status == AuthStatus.loading;

        return Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 32.0,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomFloatingNavBar(
                  currentIndex: _selectedTab,
                  onTap: isLoading
                      ? (_) {}
                      : (index) => setState(() => _selectedTab = index),
                  horizontalMargin: 0,
                  height: 55,
                  borderRadius: 15,
                  backgroundColor: AppColors.secondary,
                  borderColor: AppColors.white.withValues(alpha: 0.16),
                  glowColor: AppColors.primary,
                  glowWidth: MediaQuery.sizeOf(context).width * 0.4,
                  glowPosition: NavGlowPosition.bottom,
                  glowStyle: NavGlowStyle.glow,
                  items: [
                    FloatingNavItem(
                      child: Text(
                        'تسجيل الدخول',
                        style: AppTextStyles.font14Regular.copyWith(
                          color: AppColors.thirdColor,
                        ),
                      ),
                    ),
                    FloatingNavItem(
                      child: Text(
                        'انشاء حساب',
                        style: AppTextStyles.font14Regular.copyWith(
                          color: AppColors.thirdColor,
                        ),
                      ),
=======
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final fieldFillColor = isDark
        ? (theme.inputDecorationTheme.fillColor ?? theme.cardColor)
        : AppColors.white;
    final fieldLabelColor = isDark ? colorScheme.primary : AppColors.primary;
    final fieldHintColor = isDark
        ? colorScheme.onSurface.withValues(alpha: 0.65)
        : AppColors.primary;
    final fieldBorderColor = isDark ? theme.dividerColor : AppColors.primary;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomFloatingNavBar(
              currentIndex: _selectedTab,
              onTap: (index) => setState(() => _selectedTab = index),
              horizontalMargin: 0,
              height: 55,
              borderRadius: 15,
              backgroundColor: colorScheme.secondary,
              borderColor: colorScheme.onSurface.withValues(alpha: 0.16),
              glowColor: AppColors.white,
              glowWidth: MediaQuery.sizeOf(context).width * 0.4,
              glowPosition: NavGlowPosition.bottom,
              glowStyle: NavGlowStyle.glow,
              items: [
                FloatingNavItem(
                  child: Text(
                    'sign_in'.tr(),
                    style: AppTextStyles.font14Regular.copyWith(
                      color: _selectedTab == 0
                          ? AppColors.white
                          : colorScheme.primary,
                      fontWeight:
                          _selectedTab == 0 ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
                FloatingNavItem(
                  child: Text(
                    'sign_up'.tr(),
                    style: AppTextStyles.font14Regular.copyWith(
                      color: _selectedTab == 1
                          ? AppColors.white
                          : colorScheme.primary,
                      fontWeight:
                          _selectedTab == 1 ? FontWeight.bold : FontWeight.normal,
>>>>>>> origin/YJ
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (_selectedTab == 0) ...[
                  // Sign In Form
                  BoxWidget(
                    borderColor: AppColors.borderGrey,
                    borderWidth: 0.7,
                    color: AppColors.white,
                    child: Column(
                      children: [
                        BookingTextField.outlined(
                          controller: _emailPhoneSigninController,
                          labelText: 'Email or Phone',
                          hintText: 'Enter Your Email or Phone',
                          hintColor: AppColors.primary,
                          labelColor: AppColors.primary,
                          borderColor: AppColors.primary,
                          fillColor: AppColors.white,
                          focusedBorderColor: AppColors.secondary,
                          borderWidth: 1.5,
                          borderRadius: 12,
                        ),
                        const SizedBox(height: 15),
                        BookingTextField.outlined(
                          controller: _passwordSigninController,
                          labelText: 'Password',
                          hintText: 'Enter your password',
                          isPassword: true,
                          hintColor: AppColors.primary,
                          borderColor: AppColors.primary,
                          fillColor: AppColors.white,
                          labelColor: AppColors.primary,
                          focusedBorderColor: AppColors.secondary,
                          borderWidth: 1.5,
                          borderRadius: 12,
                        ),
                      ],
                    ),
                    verticalPadding: 12.0,
                    horizontalPadding: 16.0,
                  ),
                ] else ...[
                  // Sign Up Form
                  BoxWidget(
                    child: Column(
                      children: [
                        BookingTextField.outlined(
                          controller: _fNameSignupController,
                          labelText: 'First Name',
                          hintText: 'Enter your first name',
                          hintColor: AppColors.primary,
                          labelColor: AppColors.primary,
                          borderColor: AppColors.primary,
                          fillColor: AppColors.white,
                          focusedBorderColor: AppColors.secondary,
                          borderWidth: 1.5,
                          borderRadius: 12,
                        ),
                        const SizedBox(height: 15),
                        BookingTextField.outlined(
                          controller: _lNameSignupController,
                          labelText: 'Last Name',
                          hintText: 'Enter your last name',
                          hintColor: AppColors.primary,
                          labelColor: AppColors.primary,
                          borderColor: AppColors.primary,
                          fillColor: AppColors.white,
                          focusedBorderColor: AppColors.secondary,
                          borderWidth: 1.5,
                          borderRadius: 12,
                        ),
                        const SizedBox(height: 15),
                        BookingTextField.outlined(
                          controller: _emailSignupController,
                          labelText: 'Email or Phone',
                          hintText: 'Enter Your Email or Phone',
                          hintColor: AppColors.primary,
                          labelColor: AppColors.primary,
                          borderColor: AppColors.primary,
                          fillColor: AppColors.white,
                          focusedBorderColor: AppColors.secondary,
                          borderWidth: 1.5,
                          borderRadius: 12,
                        ),
                        const SizedBox(height: 15),
                        BookingTextField.outlined(
                          controller: _passwordSignupController,
                          labelText: 'Password',
                          hintText: 'Enter your password',
                          isPassword: true,
                          hintColor: AppColors.primary,
                          borderColor: AppColors.primary,
                          fillColor: AppColors.white,
                          labelColor: AppColors.primary,
                          focusedBorderColor: AppColors.secondary,
                          borderWidth: 1.5,
                          borderRadius: 12,
                        ),
                      ],
                    ),
                    verticalPadding: 12.0,
                    horizontalPadding: 16.0,
                  ),
                ],
                const SizedBox(height: 20),
                isLoading
                    ? const SizedBox(
                        height: 50,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : AppTextButton(
                        buttonText: _selectedTab == 0
                            ? 'تسجيل الدخول'
                            : 'انشاء حساب',
                        backgroundColor: AppColors.secondary,
                        borderRadius: 15,
                        buttonHeight: 50,
                        textStyle: AppTextStyles.font14MediumWhite.copyWith(
                          color: AppColors.thirdColor,
                        ),
                        buttonWidth: double.infinity,
                        onPressed: _submit,
                      ),
              ],
            ),
<<<<<<< HEAD
          ),
        );
      },
=======
            const SizedBox(height: 10),
            if (_selectedTab == 0) ...[
              BoxWidget(
                borderColor: theme.dividerColor,
                borderWidth: 0.7,
                color: theme.cardColor,
                verticalPadding: 12.0,
                horizontalPadding: 16.0,
                child: Column(
                  children: [
                    BookingTextField.outlined(
                      controller: _emailPhoneSigninController,
                      labelText: 'email_or_phone'.tr(),
                      hintText: 'enter_email_or_phone'.tr(),
                      hintColor: fieldHintColor,
                      labelColor: fieldLabelColor,
                      borderColor: fieldBorderColor,
                      fillColor: fieldFillColor,
                      focusedBorderColor: colorScheme.secondary,
                      borderWidth: 1.5,
                      borderRadius: 12,
                    ),
                    const SizedBox(height: 15),
                    BookingTextField.outlined(
                      controller: _passwordSigninController,
                      labelText: 'password'.tr(),
                      hintText: 'enter_password'.tr(),
                      isPassword: true,
                      hintColor: fieldHintColor,
                      borderColor: fieldBorderColor,
                      fillColor: fieldFillColor,
                      labelColor: fieldLabelColor,
                      focusedBorderColor: colorScheme.secondary,
                      borderWidth: 1.5,
                      borderRadius: 12,
                    ),
                  ],
                ),
              ),
            ] else ...[
              BoxWidget(
                borderColor: theme.dividerColor,
                borderWidth: 0.7,
                color: theme.cardColor,
                verticalPadding: 12.0,
                horizontalPadding: 16.0,
                child: Column(
                  children: [
                    BookingTextField.outlined(
                      controller: _fNameSignupController,
                      labelText: 'first_name'.tr(),
                      hintText: 'enter_first_name'.tr(),
                      hintColor: fieldHintColor,
                      labelColor: fieldLabelColor,
                      borderColor: fieldBorderColor,
                      fillColor: fieldFillColor,
                      focusedBorderColor: colorScheme.secondary,
                      borderWidth: 1.5,
                      borderRadius: 12,
                    ),
                    const SizedBox(height: 15),
                    BookingTextField.outlined(
                      controller: _lNameSignupController,
                      labelText: 'last_name'.tr(),
                      hintText: 'enter_last_name'.tr(),
                      hintColor: fieldHintColor,
                      labelColor: fieldLabelColor,
                      borderColor: fieldBorderColor,
                      fillColor: fieldFillColor,
                      focusedBorderColor: colorScheme.secondary,
                      borderWidth: 1.5,
                      borderRadius: 12,
                    ),
                    const SizedBox(height: 15),
                    BookingTextField.outlined(
                      controller: _emailSignupController,
                      labelText: 'email_or_phone'.tr(),
                      hintText: 'enter_email_or_phone'.tr(),
                      hintColor: fieldHintColor,
                      labelColor: fieldLabelColor,
                      borderColor: fieldBorderColor,
                      fillColor: fieldFillColor,
                      focusedBorderColor: colorScheme.secondary,
                      borderWidth: 1.5,
                      borderRadius: 12,
                    ),
                    const SizedBox(height: 15),
                    BookingTextField.outlined(
                      controller: _passwordSignupController,
                      labelText: 'password'.tr(),
                      hintText: 'enter_password'.tr(),
                      isPassword: true,
                      hintColor: fieldHintColor,
                      borderColor: fieldBorderColor,
                      fillColor: fieldFillColor,
                      labelColor: fieldLabelColor,
                      focusedBorderColor: colorScheme.secondary,
                      borderWidth: 1.5,
                      borderRadius: 12,
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            AppTextButton(
              buttonText: _selectedTab == 0 ? 'sign_in'.tr() : 'sign_up'.tr(),
              backgroundColor: colorScheme.secondary,
              borderRadius: 15,
              buttonHeight: 50,
              textStyle: AppTextStyles.font14MediumWhite.copyWith(
                color: colorScheme.primary,
              ),
              buttonWidth: double.infinity,
              onPressed: () {
                context.router.replaceAll([
                  MainShellRoute(children: [const HomeRoute()]),
                ]);
              },
            ),
          ],
        ),
      ),
>>>>>>> origin/YJ
    );
  }
}