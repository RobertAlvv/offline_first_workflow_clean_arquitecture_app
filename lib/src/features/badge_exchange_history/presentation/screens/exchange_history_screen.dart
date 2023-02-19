import 'package:flutter/material.dart';

class ExchangeHistoryScreen extends StatelessWidget {
  const ExchangeHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.separated(
        physics: const BouncingScrollPhysics(),
        itemCount: 20,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) => const ListTile(
          leading: Icon(Icons.price_change),
          title: Text("\$5,500.00 DOP a USD"),
          subtitle: Text("12 Diciembre 2022 - 8:15 PM"),
          trailing: Text("\$98.02 USD"),
        ),
      ),
    );
  }
}
