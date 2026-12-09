import 'package:material_ui/material_ui.dart';

class TransactionTransferTile extends StatelessWidget {
  final String title;
  final String value;
  final VoidCallback onTap;

  const TransactionTransferTile({
    required this.title,
    required this.value,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(title: Text(title), trailing: Text(value), onTap: onTap);
  }
}
