import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import '../models/parfum_model.dart';

class ParfumRepository {
  final Dio dio;
  static const String boxName = 'parfumsBox';
  static const String katalogBoxName = 'katalogBox';

  ParfumRepository() : dio = Dio();

  Future<void> initLocalData() async {
    final box = await Hive.openBox<ParfumModel>(boxName);
    if (box.isEmpty) {
      await box.putAll({
        'local_1': ParfumModel(
          id: 'local_1',
          nama: 'MYSLF EDT Intense',
          brand: 'Yves Saint Laurent',
          category: 'Woody Floral',
          rating: 4.8,
          deskripsiWangi: 'Perpaduan segar bergamot, orange blossom, dan patchouli yang maskulin.',
          imageUrl: 'assets/images/Local1.webp',
        ),
        'local_2': ParfumModel(
          id: 'local_2',
          nama: 'Artisan Blu',
          brand: 'John Varvatos',
          category: 'Citrus Aromatic',
          rating: 4.6,
          deskripsiWangi: 'Segar bernuansa laut dengan wangi bergamot, lavender, dan basil.',
          imageUrl: 'assets/images/Local2.webp',
        ),
        'local_3': ParfumModel(
          id: 'local_3',
          nama: 'Explorer',
          brand: 'Montblanc',
          category: 'Woody Aromatic',
          rating: 4.7,
          deskripsiWangi: 'Maskulin dan petualang dengan wangi bergamot, ambroxan, dan patchouli.',
          imageUrl: 'assets/images/Local3.webp',
        ),
        'local_4': ParfumModel(
          id: 'local_4',
          nama: 'Sauvage',
          brand: 'Dior',
          category: 'Aromatic Fougere',
          rating: 4.5,
          deskripsiWangi: 'Segar dan pedas dengan sentuhan bergamot dan pepper.',
          imageUrl: 'assets/images/Local4.webp',
        ),
        'local_5': ParfumModel(
          id: 'local_5',
          nama: 'Cool Water',
          brand: 'Davidoff',
          category: 'Aromatic Aquatic',
          rating: 4.5,
          deskripsiWangi: 'Legendaris dan segar dengan nuansa mint, lavender, dan lautan biru.',
          imageUrl: 'assets/images/Local5.webp',
        ),
      });
    }
  }

  Future<List<ParfumModel>> getLokalKoleksi() async {
    final box = await Hive.openBox<ParfumModel>(boxName);
    return box.values.toList();
  }

  // === POIN 2 & 3: API Integration & Local Storage Fallback ===
  // Fungsi getKatalogOnline() ini idealnya dipakai untuk memanggil API pakai DIO.
  // Karena API asli ditahan, kita pakai Future.delayed untuk simulasi koneksi internet.
  // Data hasil fetch kemudian DI-CACHE (disimpan) ke Hive (katalogBox) sebagai Fallback.
  Future<List<ParfumModel>> getKatalogOnline() async {
    // Simulasi network latency
    await Future.delayed(const Duration(seconds: 1));
    
    // 10 Parfum Rekomendasi (Mock Data)
    final mockData = [
      ParfumModel(id: 'cat_1', nama: 'Libre Intense', brand: 'Yves Saint Laurent', category: 'Oriental Fougere', rating: 4.8, deskripsiWangi: 'Aroma lavender Prancis berpadu orange blossom dan vanilla madu yang elegan.', imageUrl: 'assets/images/Catalogue1.webp'),
      ParfumModel(id: 'cat_2', nama: 'Babycat', brand: 'Yves Saint Laurent', category: 'Amber Spicy', rating: 4.9, deskripsiWangi: 'Misterius dengan paduan lada hitam, suede, dan vanilla yang creamy.', imageUrl: 'assets/images/Catalogue2.webp'),
      ParfumModel(id: 'cat_3', nama: 'CK One', brand: 'Calvin Klein', category: 'Citrus Aromatic', rating: 4.5, deskripsiWangi: 'Sangat segar dengan wangi green notes, lemon, dan sedikit wangi floral.', imageUrl: 'assets/images/Catalogue3.webp'),
      ParfumModel(id: 'cat_4', nama: 'For Him', brand: 'Karl Lagerfeld', category: 'Aromatic Fougere', rating: 4.4, deskripsiWangi: 'Aroma lavender dan apel hijau yang segar namun maskulin.', imageUrl: 'assets/images/Catalogue4.webp'),
      ParfumModel(id: 'cat_5', nama: 'White Man', brand: 'Etienne Aigner', category: 'Woody Floral Musk', rating: 4.6, deskripsiWangi: 'Wangi basil, kapulaga, dan vetiver yang clean dan menenangkan.', imageUrl: 'assets/images/Catalogue5.webp'),
      ParfumModel(id: 'cat_6', nama: 'Dunhill Man', brand: 'Alfred Dunhill', category: 'Woody Spicy', rating: 4.5, deskripsiWangi: 'Aroma geranium, lemon, dan cendana klasik khas pria berkelas.', imageUrl: 'assets/images/Catalogue6.webp'),
      ParfumModel(id: 'cat_7', nama: 'Pour Homme', brand: 'Versace', category: 'Aromatic Fougere', rating: 4.7, deskripsiWangi: 'Nuansa Mediterania yang segar dengan lemon, neroli, dan cedar.', imageUrl: 'assets/images/Catalogue7.webp'),
      ParfumModel(id: 'cat_8', nama: 'Aventus', brand: 'Creed', category: 'Chypre Fruity', rating: 4.8, deskripsiWangi: 'Kombinasi nanas yang juicy dengan aroma kayu birch yang smoky.', imageUrl: 'assets/images/Catalogue8.webp'),
      ParfumModel(id: 'cat_9', nama: 'Sauvage', brand: 'Dior', category: 'Aromatic Fougere', rating: 4.6, deskripsiWangi: 'Aroma bergamot pedas yang memikat sepanjang hari.', imageUrl: 'assets/images/Catalogue9.webp'),
      ParfumModel(id: 'cat_10', nama: 'Tobacco Vanille', brand: 'Tom Ford', category: 'Oriental Spicy', rating: 4.8, deskripsiWangi: 'Manisnya daun tembakau dan rempah vanilla hangat.', imageUrl: 'assets/images/Catalogue10.webp'),
    ];

    // Caching process with Hive (Fallback logic)
    final box = await Hive.openBox<ParfumModel>(katalogBoxName);
    
    // Preserve favorite state from cache
    for (var i = 0; i < mockData.length; i++) {
      final cachedItem = box.get(mockData[i].id);
      if (cachedItem != null) {
        mockData[i] = mockData[i].copyWith(isFavorite: cachedItem.isFavorite);
      }
      await box.put(mockData[i].id, mockData[i]);
    }
    
    return mockData;
  }

  // === POIN 3: Local Storage Fallback (Lanjutan) ===
  // Fungsi getKatalogOffline() ini adalah pahlawan saat fitur offline berjalan.
  // KatalogBloc akan memanggil fungsi ini kalau terdeteksi koneksi internet terputus.
  Future<List<ParfumModel>> getKatalogOffline() async {
    final box = await Hive.openBox<ParfumModel>(katalogBoxName);
    return box.values.toList();
  }

  Future<void> toggleKatalogFavorite(String id) async {
    final box = await Hive.openBox<ParfumModel>(katalogBoxName);
    final parfum = box.get(id);
    if (parfum != null) {
      await box.put(id, parfum.copyWith(isFavorite: !parfum.isFavorite));
    }
  }

  Future<void> addParfum(ParfumModel parfum) async {
    final box = await Hive.openBox<ParfumModel>(boxName);
    await box.put(parfum.id, parfum);
  }

  Future<void> deleteParfum(String id) async {
    final box = await Hive.openBox<ParfumModel>(boxName);
    await box.delete(id);
  }
}
