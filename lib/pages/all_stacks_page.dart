import 'package:flutter/material.dart';
import 'package:flutter_stocks/components/stock_item_component.dart';

class AllStacksPage extends StatelessWidget {
  const AllStacksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('stocks'),),
      body: Container(
        color: Colors.white,
        child: ListView(
          children: [
            SizedBox(height: 16,),
            StockItemComponent(),
            StockItemComponent(),
            StockItemComponent(),
            StockItemComponent(),
            StockItemComponent(),
            StockItemComponent(),
            StockItemComponent(),
            StockItemComponent(),
            StockItemComponent(),
            StockItemComponent(),
          ],
        ),
      ),
    );
  }
}
