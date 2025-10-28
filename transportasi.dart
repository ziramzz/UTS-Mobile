// SmartRide: Sistem Pemesanan Transportasi Terpadu
// Dibuat oleh: [Ramzi]
// -----------------------------------------------
// Konsep OOP: Abstraksi, Inheritance, Enkapsulasi, Polimorfisme, dan Fungsi Global

// Kelas Abstrak -------------------------------------------------------
abstract class Transportasi {
  String id;
  String nama;
  double _tarifDasar; // bersifat private
  int kapasitas;

  Transportasi(this.id, this.nama, this._tarifDasar, this.kapasitas);

  // Getter untuk tarif dasar (enkapsulasi)
  double get tarifDasar => _tarifDasar;

  // Method abstrak
  double hitungTarif(int jumlahPenumpang);

  // Menampilkan informasi transportasi
  void tampilInfo() {
    print("ID: $id");
    print("Nama: $nama");
    print("Tarif Dasar: Rp${_tarifDasar.toStringAsFixed(2)}");
    print("Kapasitas: $kapasitas penumpang");
  }
}

// --------------------------------------------------------------------
// Kelas Turunan: Taksi
class Taksi extends Transportasi {
  double jarak; // dalam kilometer

  Taksi(String id, String nama, double tarifDasar, int kapasitas, this.jarak)
      : super(id, nama, tarifDasar, kapasitas);

  @override
  double hitungTarif(int jumlahPenumpang) {
    return tarifDasar * jarak;
  }

  @override
  void tampilInfo() {
    super.tampilInfo();
    print("Jenis: Taksi");
    print("Jarak: $jarak km");
    print("--------------------------------");
  }
}

// --------------------------------------------------------------------
// Kelas Turunan: Bus
class Bus extends Transportasi {
  bool adaWifi;

  Bus(String id, String nama, double tarifDasar, int kapasitas, this.adaWifi)
      : super(id, nama, tarifDasar, kapasitas);

  @override
  double hitungTarif(int jumlahPenumpang) {
    return (tarifDasar * jumlahPenumpang) + (adaWifi ? 5000 : 0);
  }

  @override
  void tampilInfo() {
    super.tampilInfo();
    print("Jenis: Bus");
    print("Ada Wifi: ${adaWifi ? "Ya" : "Tidak"}");
    print("--------------------------------");
  }
}

// --------------------------------------------------------------------
// Kelas Turunan: Pesawat
class Pesawat extends Transportasi {
  String kelasPenerbangan; // Ekonomi / Bisnis

  Pesawat(String id, String nama, double tarifDasar, int kapasitas, this.kelasPenerbangan)
      : super(id, nama, tarifDasar, kapasitas);

  @override
  double hitungTarif(int jumlahPenumpang) {
    return tarifDasar *
        jumlahPenumpang *
        (kelasPenerbangan == "Bisnis" ? 1.5 : 1.0);
  }

  @override
  void tampilInfo() {
    super.tampilInfo();
    print("Jenis: Pesawat");
    print("Kelas: $kelasPenerbangan");
    print("--------------------------------");
  }
}

// --------------------------------------------------------------------
// Kelas Pemesanan
class Pemesanan {
  String idPemesanan;
  String namaPelanggan;
  Transportasi transportasi;
  int jumlahPenumpang;
  double totalTarif;

  Pemesanan(this.idPemesanan, this.namaPelanggan, this.transportasi,
      this.jumlahPenumpang, this.totalTarif);

  // Menampilkan detail pemesanan
  void cetakStruk() {
    print("========== STRUK PEMESANAN ==========");
    print("ID Pemesanan : $idPemesanan");
    print("Nama Pelanggan: $namaPelanggan");
    print("Transportasi  : ${transportasi.nama}");
    print("Jumlah Penumpang: $jumlahPenumpang");
    print("Total Tarif   : Rp${totalTarif.toStringAsFixed(2)}");
    print("=====================================\n");
  }

  // Simulasi penyimpanan ke database (Map)
  Map<String, dynamic> toMap() {
    return {
      'idPemesanan': idPemesanan,
      'namaPelanggan': namaPelanggan,
      'transportasi': transportasi.nama,
      'jumlahPenumpang': jumlahPenumpang,
      'totalTarif': totalTarif
    };
  }
}

// --------------------------------------------------------------------
// Fungsi Global

// Membuat pemesanan baru
Pemesanan buatPemesanan(
    Transportasi t, String nama, int jumlahPenumpang, String idPemesanan) {
  double total = t.hitungTarif(jumlahPenumpang);
  return Pemesanan(idPemesanan, nama, t, jumlahPenumpang, total);
}

// Menampilkan semua data pemesanan
void tampilSemuaPemesanan(List<Pemesanan> daftar) {
  print("======= RIWAYAT PEMESANAN SMART RIDE =======");
  for (var p in daftar) {
    p.cetakStruk();
  }
  print("============================================");
}

// --------------------------------------------------------------------
// Fungsi Main
void main() {
  // Membuat objek transportasi
  Taksi taksi1 = Taksi("T001", "BlueBird", 7500, 4, 12.5);
  Bus bus1 = Bus("B001", "TransJakarta", 3000, 40, true);
  Pesawat pesawat1 = Pesawat("P001", "Garuda Indonesia", 1500000, 200, "Bisnis");

  // Menampilkan info transportasi
  taksi1.tampilInfo();
  bus1.tampilInfo();
  pesawat1.tampilInfo();

  // Membuat beberapa pemesanan
  List<Pemesanan> daftarPemesanan = [];

  Pemesanan p1 = buatPemesanan(taksi1, "Ramzi", 2, "ORD001");
  Pemesanan p2 = buatPemesanan(bus1, "Dodi", 5, "ORD002");
  Pemesanan p3 = buatPemesanan(pesawat1, "Citra", 3, "ORD003");

  // Menyimpan ke list
  daftarPemesanan.addAll([p1, p2, p3]);

  // Menampilkan semua riwayat
  tampilSemuaPemesanan(daftarPemesanan);
}
