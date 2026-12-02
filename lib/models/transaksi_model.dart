class TransaksiModel {
  final double subtotal;
  final int harga;
  final int jumlah;
  final double pajak;
  final double total;

  TransaksiModel({
    required this.subtotal,
    required this.harga,
    required this.jumlah,
    required this.pajak,
    required this.total,
  });

  factory TransaksiModel.hitung(int harga, int jumlah) {
    double subtotal = (harga * jumlah).toDouble();
    double pajak = subtotal * 0.05;
    double total = subtotal + pajak;

    return TransaksiModel(
      subtotal: subtotal,
      pajak: pajak,
      total: total,
      harga: harga,
      jumlah: jumlah,
    );
  }
}
