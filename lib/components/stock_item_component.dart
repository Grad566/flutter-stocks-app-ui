import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StockItemComponent extends StatelessWidget {
  const StockItemComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24),
      width: double.infinity,
      child: GestureDetector(
        onTap: () {
          context.push('/company');
        },
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image(
                  image: AssetImage('assets/google_image.png'),
                  width: 48,
                  height: 48,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Google",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Alphabet CO",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                          color: Color.fromRGBO(95, 103, 111, 1),
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "2346\$",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "2.35%",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color.fromRGBO(25, 175, 0, 1),
                      ),
                    ),
                  ],
                )
              ],
            ),
            SizedBox(height: 16),
            Container(
              color: Color.fromRGBO(230, 230, 230, 1),
              height: 1,
              width: double.infinity,
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
