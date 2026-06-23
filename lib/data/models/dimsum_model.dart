/// A data model representing a Dimsum menu item.
class DimsumModel {
  final String id;
  final String nama;
  final int harga;
  final int stok;

  const DimsumModel({
    required this.id,
    required this.nama,
    required this.harga,
    required this.stok,
  });

  /// Creates a [DimsumModel] from a JSON map.
  factory DimsumModel.fromJson(Map<String, dynamic> json) {
    return DimsumModel(
      id: json['id'] as String? ?? '',
      nama: json['nama'] as String? ?? '',
      harga: (json['harga'] as num? ?? 0).toInt(),
      stok: (json['stok'] as num? ?? 0).toInt(),
    );
  }

  /// Converts the [DimsumModel] instance to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'harga': harga,
      'stok': stok,
    };
  }

  /// Creates a copy of this [DimsumModel] with the given fields replaced.
  DimsumModel copyWith({
    String? id,
    String? nama,
    int? harga,
    int? stok,
  }) {
    return DimsumModel(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      harga: harga ?? this.harga,
      stok: stok ?? this.stok,
    );
  }
}
