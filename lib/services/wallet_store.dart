
import 'package:flutter/foundation.dart';

class WalletStore {
  static final ValueNotifier<double> balance =
  ValueNotifier<double>(1000000.00);

  static bool deduct(double amount) {
    if (amount <= 0 || balance.value < amount) {
      return false;
    }

    balance.value -= amount;
    return true;
  }
}