import 'package:flutter_test/flutter_test.dart';
import 'package:sunumarket/main.dart';

void main() {
  testWidgets('SplashScreen displays SunuMarket then navigates to HomeScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Vérifie l'affichage initial du Splash Screen
    expect(find.text('SunuMarket'), findsOneWidget);
    expect(find.text('Votre catalogue e-commerce malin'), findsOneWidget);

    // Simule l'écoulement des 2 secondes du Timer
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Vérifie la redirection vers l'écran principal
    expect(find.text('Bienvenue !'), findsOneWidget);
    expect(
      find.text('Bienvenue sur le catalogue SunuMarket !'),
      findsOneWidget,
    );
  });
}
