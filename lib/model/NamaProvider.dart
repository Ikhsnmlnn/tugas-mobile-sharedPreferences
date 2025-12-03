import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NamaProvider extends ChangeNotifier {
  List<String> _daftarNama = [];
  List<String> get daftarNama => _daftarNama;

  NamaProvider() {
    _loadNama();
  }

  Future<void> _loadNama() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _daftarNama = prefs.getStringList('daftarNama') ?? [];
    notifyListeners();
  }

  Future<void> _saveNama() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('daftarNama', _daftarNama);
  }

  void tambahNama(String nama) {
    _daftarNama.add(nama);
    _saveNama();
    notifyListeners();
  }

  void hapusNama(int index) {
    _daftarNama.removeAt(index);
    _saveNama();
    notifyListeners();
  }
}
