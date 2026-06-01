import 'package:flutter_lessons/features/crypto_coin/crypto_coin.dart';
import 'package:flutter_lessons/features/crypto_list/crypto_list.dart';

final routes = {
  '/': (context) => CryptoListScreen(),
  '/coin': (context) => CryptoCoinScreen(),
};
