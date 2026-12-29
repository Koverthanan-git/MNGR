/// Immutable monetary amount stored strictly as integer paise (1 INR = 100 paise).
/// Floating-point arithmetic is never used for money.
class Money implements Comparable<Money> {
  const Money(this.paise);

  static const Money zero = Money(0);

  final int paise;

  bool get isZero => paise == 0;
  bool get isPositive => paise > 0;
  bool get isNegative => paise < 0;

  Money abs() => Money(paise.abs());
  Money operator -() => Money(-paise);
  Money operator +(Money other) => Money(paise + other.paise);
  Money operator -(Money other) => Money(paise - other.paise);
  Money operator *(int factor) => Money(paise * factor);

  bool operator <(Money other) => paise < other.paise;
  bool operator <=(Money other) => paise <= other.paise;
  bool operator >(Money other) => paise > other.paise;
  bool operator >=(Money other) => paise >= other.paise;

  @override
  int compareTo(Money other) => paise.compareTo(other.paise);

  @override
  bool operator ==(Object other) => other is Money && other.paise == paise;

  @override
  int get hashCode => paise.hashCode;

  /// Parses an Indian or plain rupee string (e.g. "₹1,23,456.78", "-500", "15.5")
  /// into exact integer paise without floating-point rounding.
  static Money parse(String raw) {
    final cleaned = raw.trim().replaceAll('₹', '').replaceAll(',', '').replaceAll(' ', '');
    if (cleaned.isEmpty) {
      throw const FormatException('Amount cannot be empty');
    }

    var negative = false;
    var body = cleaned;
    if (body.startsWith('-')) {
      negative = true;
      body = body.substring(1);
    } else if (body.startsWith('+')) {
      body = body.substring(1);
    }

    if (body.isEmpty || !RegExp(r'^\d+(\.\d{1,2})?$').hasMatch(body)) {
      throw FormatException('Invalid rupee amount: "$raw"');
    }

    final dotIndex = body.indexOf('.');
    final int rupees;
    final int subPaise;
    if (dotIndex == -1) {
      rupees = int.parse(body);
      subPaise = 0;
    } else {
      rupees = int.parse(body.substring(0, dotIndex));
      final frac = body.substring(dotIndex + 1).padRight(2, '0');
      subPaise = int.parse(frac);
    }

    final total = rupees * 100 + subPaise;
    return Money(negative ? -total : total);
  }

  static Money? tryParse(String raw) {
    try {
      return parse(raw);
    } on FormatException {
      return null;
    }
  }

  @override
  String toString() => IndianMoneyFormatter.format(this);
}

/// Formats integer paise in standard Indian numbering (₹1,23,456.00).
class IndianMoneyFormatter {
  const IndianMoneyFormatter._();

  static String format(
    Money money, {
    bool includeSymbol = true,
    bool includeDecimals = true,
  }) {
    return formatPaise(
      money.paise,
      includeSymbol: includeSymbol,
      includeDecimals: includeDecimals,
    );
  }

  static String formatPaise(
    int paise, {
    bool includeSymbol = true,
    bool includeDecimals = true,
  }) {
    final negative = paise < 0;
    final absPaise = paise.abs();
    final rupees = absPaise ~/ 100;
    final remPaise = absPaise % 100;

    final grouped = _groupIndian(rupees.toString());
    final decimals = includeDecimals ? '.${remPaise.toString().padLeft(2, '0')}' : '';
    final symbol = includeSymbol ? '₹' : '';
    final sign = negative ? '-' : '';
    return '$sign$symbol$grouped$decimals';
  }

  /// Plain editable string without currency symbol or commas (e.g. "1234.50").
  static String formatInputPaise(int paise) {
    final negative = paise < 0;
    final absPaise = paise.abs();
    final rupees = absPaise ~/ 100;
    final remPaise = absPaise % 100;
    final sign = negative ? '-' : '';
    if (remPaise == 0) {
      return '$sign$rupees';
    }
    return '$sign$rupees.${remPaise.toString().padLeft(2, '0')}';
  }

  static String _groupIndian(String digits) {
    if (digits.length <= 3) return digits;
    final lastThree = digits.substring(digits.length - 3);
    var rest = digits.substring(0, digits.length - 3);
    final groups = <String>[];
    while (rest.length > 2) {
      groups.add(rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) {
      groups.add(rest);
    }
    return '${groups.reversed.join(',')},$lastThree';
  }
}
