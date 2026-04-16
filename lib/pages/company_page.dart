import 'package:flutter/material.dart';
import 'package:flutter_stocks/components/line_chart.dart';

class CompanyPage extends StatelessWidget {
  const CompanyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Google")),
      body: Container(
        color: Colors.white,
        child: ListView(
          children: [
            SizedBox(height: 28),
            _buildHeader(context),
            SizedBox(height: 20),
            SizedBox(height: 28),
            _buildStatisticHeader(context),
            LineChartSample4(),
            _buildStatisticLine(
              context,
              "Previous Close",
              "\$1,800",
              Colors.black,
            ),
            _buildStatisticLine(
              context,
              "Opening Price",
              "\$1,860",
              Colors.black,
            ),
            _buildStatisticLine(
              context,
              "24H Returns %",
              "2.35%",
              Colors.green,
            ),
            _buildStatisticLine(context, "Ask Price", "\$1,923", Colors.black),
            _buildStatisticLine(
              context,
              "Predicted 24H Returns",
              "1.20%",
              Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24),
      width: double.infinity,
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
                        fontWeight: FontWeight.w900,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 2),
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
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "2.35% in last 7 days",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color.fromRGBO(25, 175, 0, 1),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24),
      width: double.infinity,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Statistics",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16,)
        ],
      ),
    );
  }

  Widget _buildStatisticLine(
    BuildContext context,
    String title,
    String value,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24),
      width: double.infinity,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w200,
                        color: Color.fromRGBO(95, 103, 111, 1),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
          SizedBox(height: 16,),
          Container(
            color: Color.fromRGBO(230, 230, 230, 1),
            height: 1,
            width: double.infinity,
          ),
          SizedBox(height: 16,),
        ],
      ),
    );
  }
}
