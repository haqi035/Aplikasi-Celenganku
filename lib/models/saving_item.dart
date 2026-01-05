class SavingItem {
  final int? id;
  final String name;
  final String? imagePath;
  final double price;
  final int targetCount; // Berapa kali target menabung
  final double currentAmount; // Jumlah yang sudah terkumpul
  final DateTime createdAt;

  SavingItem({
    this.id,
    required this.name,
    this.imagePath,
    required this.price,
    required this.targetCount,
    this.currentAmount = 0.0,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Hitung jumlah yang harus ditabung per periode
  double get amountPerPeriod => price / targetCount;

  // Hitung sisa yang harus ditabung
  double get remainingAmount => (price - currentAmount).clamp(0.0, price);

  // Cek apakah target sudah tercapai
  bool get isCompleted => currentAmount >= price;

  // Hitung progress dalam persen
  double get progressPercentage => (currentAmount / price * 100).clamp(0.0, 100.0);

  // Convert to Map untuk database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'imagePath': imagePath,
      'price': price,
      'targetCount': targetCount,
      'currentAmount': currentAmount,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Create from Map dari database
  factory SavingItem.fromMap(Map<String, dynamic> map) {
    return SavingItem(
      id: map['id'] as int?,
      name: map['name'] as String,
      imagePath: map['imagePath'] as String?,
      price: map['price'] as double,
      targetCount: map['targetCount'] as int,
      currentAmount: map['currentAmount'] as double? ?? 0.0,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  // Copy with method untuk update
  SavingItem copyWith({
    int? id,
    String? name,
    String? imagePath,
    double? price,
    int? targetCount,
    double? currentAmount,
    DateTime? createdAt,
  }) {
    return SavingItem(
      id: id ?? this.id,
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
      price: price ?? this.price,
      targetCount: targetCount ?? this.targetCount,
      currentAmount: currentAmount ?? this.currentAmount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}



