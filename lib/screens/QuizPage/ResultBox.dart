import 'package:dort_islem/screens/Stars.dart';
import 'package:dort_islem/service/Records.dart';
import 'package:flutter/material.dart';

import '../../colors.dart';
import '../../l10n/language.dart';

class ResultBox extends StatelessWidget {
  const ResultBox(
      {super.key,
      required this.result,
      required this.best,
      required this.isRecord,
      required this.questionLength,
      required this.onPressed});

  final int result;
  final int best;
  final bool isRecord;
  final int questionLength;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      backgroundColor: backgroundColor,
      content: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundImage: result == questionLength / 2
                  ? const AssetImage("assets/images/calis.png")
                  : result < questionLength / 2
                      ? const AssetImage("assets/images/yeterli.png")
                      : const AssetImage("assets/images/basarili.png"),
              radius: 80,
              backgroundColor: result == questionLength / 2
                  ? Colors.yellow
                  : result < questionLength / 2
                      ? incorrect
                      : correct,
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              "Sonuç".tr,
              style: TextStyle(color: natural, fontSize: 22),
            ),
            const SizedBox(
              height: 20,
            ),
            Stars(count: starsFor(result, questionLength), size: 40),
            const SizedBox(
              height: 10,
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: result == questionLength / 2
                    ? Colors.yellow
                    : result < questionLength / 2
                        ? incorrect
                        : correct,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50)),
              ),
              child: Text(
                "$result/$questionLength",
                style: const TextStyle(fontSize: 30),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              result == questionLength / 2
                  ? "Neredeyse!".tr
                  : result < questionLength / 2
                      ? "Tekrar dene".tr
                      : "Başarılı".tr,
              style: const TextStyle(color: natural),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              isRecord
                  ? "Yeni rekor!".tr
                  : 'En iyi: {n}/{total}'
                      .trWith({'n': best, 'total': questionLength}),
              style: TextStyle(
                color: isRecord ? Colors.amber : natural,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 25,
            ),
            GestureDetector(
              onTap: onPressed,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.refresh_sharp,
                      color: Colors.blue,
                    ),
                    Text(
                      'Baştan Başla '.tr,
                      style: TextStyle(
                          color: Colors.blue, fontSize: 20, letterSpacing: 1),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 20,
              width: 15,
            ),
            GestureDetector(
              onTap: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.home,
                      color: Colors.blue,
                    ),
                    Text(
                      'Ana Menü'.tr,
                      style: TextStyle(
                          color: Colors.blue, fontSize: 20, letterSpacing: 1),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
