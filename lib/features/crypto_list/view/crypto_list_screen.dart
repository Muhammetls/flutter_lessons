import 'package:flutter/material.dart';
import 'package:flutter_lessons/features/crypto_list/widgets/crypto_coin_tile.dart';
import 'package:flutter_lessons/features/crypto_list/widgets/widgets.dart';
class CryptoListScreen extends StatefulWidget {
  const CryptoListScreen({super.key});

  @override
  State<CryptoListScreen> createState() => _CryptoListScreenState();
}

class _CryptoListScreenState extends State<CryptoListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CryptoCurrenciesList'),
        centerTitle: true,
        // backgroundColor: Colors.yellow,
      ),
      body: ListView.separated(
        separatorBuilder: (context, index) => Divider(),
        itemCount: 20,
        itemBuilder: (context, i) {
         final theme = Theme.of(context);
          const coinName = 'Bitcoin';
          return CryptoCoinTile(theme:theme , coinName: coinName);
        },
      ),
    );
  }
}


