class Transaction {
  final int? id;
  final int savingItemId;
  final double amount;
  final DateTime date;
  final String? notes;

  Transaction({
    this.id,
    required this.savingItemId,
    required this.amount,
    DateTime? date,
    this.notes,
  }) : date = date ?? DateTime.now();

  // Convert to Map untuk database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'savingItemId': savingItemId,
      'amount': amount,
      'date': date.toIso8601String(),
      'notes': notes,
    };
  }

  // Create from Map dari database
  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'] as int?,
      savingItemId: map['savingItemId'] as int,
      amount: map['amount'] as double,
      date: DateTime.parse(map['date'] as String),
      notes: map['notes'] as String?,
    );
  }

  // Copy with method untuk update
  Transaction copyWith({
    int? id,
    int? savingItemId,
    double? amount,
    DateTime? date,
    String? notes,
  }) {
    return Transaction(
      id: id ?? this.id,
      savingItemId: savingItemId ?? this.savingItemId,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      notes: notes ?? this.notes,
    );
  }
}



