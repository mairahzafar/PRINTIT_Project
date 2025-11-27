import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:printit/main.dart';
import 'package:printit/screens/splash_screen.dart';
import 'package:printit/screens/login_screen.dart';
import 'package:printit/screens/signup_screen.dart';
import 'package:printit/screens/home_page.dart';
import 'package:printit/screens/shops_screen.dart';
import 'package:printit/screens/order_print_page.dart';
import 'package:printit/screens/payment_screen.dart';
import 'package:printit/screens/admin_login_screen.dart';
import 'package:printit/screens/admin_signup_screen.dart';
import 'package:printit/screens/admin_dashboard.dart';
import 'package:printit/screens/create_shop_screen.dart';
import 'package:printit/screens/set_prices_screen.dart';
import 'package:printit/screens/admin_order_details_screen.dart';

void main() {
  group('Customer Flow Tests', () {
    testWidgets('SplashScreen loads first', (WidgetTester tester) async {
      await tester.pumpWidget(const PrintITApp());
      expect(find.byType(SplashScreen), findsOneWidget);
    });

    testWidgets('Navigate to LoginScreen', (WidgetTester tester) async {
      await tester.pumpWidget(const PrintITApp());
      await tester.pumpAndSettle();

      await tester.runAsync(() async {
        Navigator.of(tester.element(find.byType(SplashScreen)))
            .pushNamed('/login');
      });
      await tester.pumpAndSettle();

      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('Navigate to SignUpScreen', (WidgetTester tester) async {
      await tester.pumpWidget(const PrintITApp());
      await tester.pumpAndSettle();

      await tester.runAsync(() async {
        Navigator.of(tester.element(find.byType(SplashScreen)))
            .pushNamed('/signup');
      });
      await tester.pumpAndSettle();

      expect(find.byType(SignUpScreen), findsOneWidget);
    });

    testWidgets(
        'Full Customer Flow: Login -> Home -> Shops -> Order -> Payment',
        (WidgetTester tester) async {
      await tester.pumpWidget(const PrintITApp());
      await tester.pumpAndSettle();

      final navigator = Navigator.of(tester.element(find.byType(SplashScreen)));

      // Login
      await tester.runAsync(() async {
        navigator.pushNamed('/login');
      });
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);

      // Shops
      await tester.runAsync(() async {
        navigator.pushNamed('/shops');
      });
      await tester.pumpAndSettle();
      expect(find.byType(ShopsScreen), findsOneWidget);

      // Home
      await tester.runAsync(() async {
        navigator.pushNamed('/home');
      });
      await tester.pumpAndSettle();
      expect(find.byType(HomePage), findsOneWidget);

      // Order Print
      await tester.runAsync(() async {
        navigator.pushNamed('/order_print');
      });
      await tester.pumpAndSettle();
      expect(find.byType(OrderPrintPage), findsOneWidget);

      // Payment
      await tester.runAsync(() async {
        navigator.pushNamed('/payment');
      });
      await tester.pumpAndSettle();
      expect(find.byType(PaymentScreen), findsOneWidget);
    });
  });

  group('Admin Flow Tests', () {
    testWidgets('Admin login and signup screens load',
        (WidgetTester tester) async {
      await tester.pumpWidget(const PrintITApp());
      await tester.pumpAndSettle();

      final navigator = Navigator.of(tester.element(find.byType(SplashScreen)));

      // Admin login
      await tester.runAsync(() async {
        navigator.pushNamed('/admin_login');
      });
      await tester.pumpAndSettle();
      expect(find.byType(AdminLoginScreen), findsOneWidget);

      // Admin signup
      await tester.runAsync(() async {
        navigator.pushNamed('/admin_signup');
      });
      await tester.pumpAndSettle();
      expect(find.byType(AdminSignupScreen), findsOneWidget);
    });

    testWidgets(
        'Full Admin Flow: Dashboard -> Create Shop -> Set Prices -> Order Details',
        (WidgetTester tester) async {
      await tester.pumpWidget(const PrintITApp());
      await tester.pumpAndSettle();

      final navigator = Navigator.of(tester.element(find.byType(SplashScreen)));
      // Create Shop
      await tester.runAsync(() async {
        navigator.pushNamed('/create_shop');
      });
      await tester.pumpAndSettle();
      expect(find.byType(CreateShopScreen), findsOneWidget);

      // Set Prices
      await tester.runAsync(() async {
        navigator.pushNamed('/set_prices');
      });
      await tester.pumpAndSettle();
      expect(find.byType(SetPricesScreen), findsOneWidget);

      // Admin Dashboard
      await tester.runAsync(() async {
        navigator.pushNamed('/admin_dashboard');
      });
      await tester.pumpAndSettle();
      expect(find.byType(AdminDashboard), findsOneWidget);

      // Admin Order Details with arguments
      final Map<String, String> args = {
        'orderId': '999',
        'customerName': 'Alice',
      };

      await tester.runAsync(() async {
        navigator.pushNamed('/admin_order_details', arguments: args);
      });
      await tester.pumpAndSettle();

      expect(find.byType(AdminOrderDetailsScreen), findsOneWidget);
      expect(find.text('Alice'), findsOneWidget);
      expect(find.text('999'), findsOneWidget);
    });
  });

  group('Admin Order Details fallback', () {
    testWidgets(
        'AdminOrderDetailsScreen fallback works when no arguments provided',
        (WidgetTester tester) async {
      await tester.pumpWidget(const PrintITApp());
      await tester.pumpAndSettle();

      final navigator = Navigator.of(tester.element(find.byType(SplashScreen)));

      await tester.runAsync(() async {
        navigator.pushNamed('/admin_order_details');
      });
      await tester.pumpAndSettle();

      expect(find.byType(AdminOrderDetailsScreen), findsOneWidget);
      expect(find.text('Unknown Customer'), findsOneWidget);
      expect(find.text('ERROR_NO_ID'), findsOneWidget);
    });
  });
}
