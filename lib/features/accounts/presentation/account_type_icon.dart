import 'package:flutter/material.dart';

import '../../../core/enums.dart';

/// Значок типа счёта.
IconData accountTypeIcon(AccountType type) => switch (type) {
  AccountType.cash => Icons.payments,
  AccountType.card => Icons.credit_card,
  AccountType.savings => Icons.savings,
};
