import 'package:flutter/material.dart';
import '../services/shop_service.dart';
import 'package:provider/provider.dart';

class ShopPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final shop = Provider.of<ShopService>(context, listen: false);
    final items = shop.items;
    return Scaffold(
      appBar: AppBar(title: Text('Shop'), backgroundColor: Color(0xFF0E0E0E)),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: items.map((i) => Card(
          color: Color(0xFF121212),
          margin: EdgeInsets.only(bottom:12),
          child: ListTile(
            title: Text(i['name']),
            subtitle: Text('\${i['price']} Coins'),
            trailing: Icon(Icons.shopping_cart, color: Color(0xFF00D27F)),
          ),
        )).toList(),
      ),
    );
  }
}