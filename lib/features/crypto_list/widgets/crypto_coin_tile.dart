import 'package:flutter/material.dart';

class CryptoCoinTile extends StatelessWidget {
  const CryptoCoinTile({
    super.key,
    required this.theme,
    required this.coinName,
  });

  final ThemeData theme;
  final String coinName;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset('assets/bitcoin.png'),
      title: Text("Bitcoin", style: theme.textTheme.bodyMedium),
      subtitle: Text("200000\$", style: theme.textTheme.labelSmall),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () {
        Navigator.of(context).pushNamed('/coin', arguments: coinName);
      },
    );
  }
}
