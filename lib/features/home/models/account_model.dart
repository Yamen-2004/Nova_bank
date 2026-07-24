/// Distinguishes account visuals (icon + color) on the Home dashboard.
enum AccountType { current, savings }

class AccountModel {
  const AccountModel({
    required this.id,
    required this.name,
    required this.maskedNumber,
    required this.balance,
    required this.currency,
    required this.type,
  });

  final String id;
  final String name;
  final String maskedNumber;
  final double balance;
  final String currency;
  final AccountType type;
}
