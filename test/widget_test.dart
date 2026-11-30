import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:pasflutterapp/controller/detailmakanan_controller.dart';
import 'package:pasflutterapp/main.dart';
import 'package:pasflutterapp/models/makananmodel.dart';
import 'package:pasflutterapp/models/team_model.dart';

void main() {
  tearDown(() {
    Get.reset();
  });

  testWidgets('Login page renders username, password, and Login button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Login Page'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Username'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Password'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
  });

  test('DetailMakananController computes subtotal, PPN 5%, and total bayar', () {
    Get.testMode = true;
    final controller = DetailMakananController();
    controller.makanan = MakananModel(
      namaMakanan: 'Nasi Goreng Spesial',
      hargaMakanan: '25.000',
      gambarMakanan: 'https://example.com/nasgor.jpg',
      deskripsiMakanan: 'Nasi goreng spesial',
    );

    final valid = controller.calculatePembayaran(2);

    expect(valid, isTrue);
    expect(controller.quantity.value, 2);
    expect(controller.subtotal.value, 50000);
    expect(controller.banyakPPN.value, 2500);
    expect(controller.grandTotal.value, 52500);
  });

  test('PremierLeagueModel parses team JSON fields correctly', () {
    const sampleJson = '''
    {
      "teams": [
        {
          "idTeam": "133604",
          "strTeam": "Arsenal",
          "strStadium": "Emirates Stadium",
          "strBadge": "https://example.com/arsenal.png",
          "strDescriptionEn": "Arsenal Football Club"
        }
      ]
    }
    ''';

    final model = premierLeagueModelFromJson(sampleJson);

    expect(model.teams.length, 1);
    expect(model.teams.first.strTeam, 'Arsenal');
    expect(model.teams.first.strStadium, 'Emirates Stadium');
    expect(model.teams.first.strBadge, 'https://example.com/arsenal.png');
  });
}
