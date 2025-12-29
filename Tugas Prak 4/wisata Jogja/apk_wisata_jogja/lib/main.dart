import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tempat Wisata Yogyakarta',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const DaftarTempatWisata(),
    );
  }
}

class KategoriWisata {
  final String nama;
  final IconData icon;
  final String gambarUrl;
  final List<TempatWisata> daftarTempat;

  KategoriWisata({
    required this.nama,
    required this.icon,
    required this.gambarUrl,
    required this.daftarTempat,
  });
}

class TempatWisata {
  final String nama;
  final String gambarUrl;
  final String rating;
  final String lokasi;
  final String deskripsi;

  TempatWisata({
    required this.nama,
    required this.gambarUrl,
    required this.rating,
    required this.lokasi,
    required this.deskripsi,
  });
}

class DaftarTempatWisata extends StatelessWidget {
  const DaftarTempatWisata({super.key});

  @override
  Widget build(BuildContext context) {
    // Data kategori dengan tempat wisata
    final List<KategoriWisata> kategoriList = [
      KategoriWisata(
        nama: 'Candi',
        icon: Icons.temple_hindu,
        gambarUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNr7rTPuo_9m1EktbgDbW0QyPlp6GzSIFSyA&s',
        daftarTempat: [
          TempatWisata(
            nama: 'Candi Prambanan',
            gambarUrl:
                'https://www.worldhistory.org/img/r/p/1500x1500/9249.jpg',
            rating: '⭐ 4.8',
            lokasi: 'Sleman, Yogyakarta',
            deskripsi:
                'Candi Hindu terbesar di Indonesia yang dibangun pada abad ke-9. Kompleks candi ini memiliki arsitektur yang megah dan merupakan salah satu Situs Warisan Dunia UNESCO.',
          ),
          TempatWisata(
            nama: 'Candi Ratu Boko',
            gambarUrl:
                'https://www.sabilaholiday.com/wp-content/uploads/2024/05/Candi-Ratu-Boko.jpg',
            rating: '⭐ 4.7',
            lokasi: 'Prambanan, Yogyakarta',
            deskripsi:
                'Kompleks istana peninggalan kerajaan kuno dengan pemandangan sunset yang spektakuler.',
          ),
          TempatWisata(
            nama: 'Candi Sambisari',
            gambarUrl:
                'https://i1.wp.com/risetcdn.jatimtimes.com/images/2021/06/19/Candi-Sambisari-Foto-JejakPiknik.com-Pe81514a24aa67e74.jpg?q=100&resize=1200,675',
            rating: '⭐ 4.5',
            lokasi: 'Sleman, Yogyakarta',
            deskripsi:
                'Candi Hindu yang ditemukan terkubur di bawah tanah sedalam 6,5 meter.',
          ),
          TempatWisata(
            nama: 'Candi Ijo',
            gambarUrl:
                'https://www.suwatu.id/wp-content/uploads/2021/06/CANDI-05-IJO.jpg',
            rating: '⭐ 4.4',
            lokasi: 'Sleman, Yogyakarta',
            deskripsi:
                'Candi yang terletak di bukit tertinggi di Yogyakarta dengan pemandangan kota yang menakjubkan.',
          ),
        ],
      ),
      KategoriWisata(
        nama: 'Pantai',
        icon: Icons.beach_access,
        gambarUrl:
            'https://www.shutterstock.com/image-vector/beach-landscape-palm-trees-260nw-2290995191.jpg',
        daftarTempat: [
          TempatWisata(
            nama: 'Pantai Parangtritis',
            gambarUrl:
                'https://superlive.id/storage/articles/bab99ff3-fcfa-4d9e-8a64-44359c720a84.jpg',
            rating: '⭐ 4.5',
            lokasi: 'Bantul, Yogyakarta',
            deskripsi:
                'Pantai pasir hitam yang terkenal dengan pemandangan sunset yang indah dan legenda Nyi Roro Kidul.',
          ),
          TempatWisata(
            nama: 'Pantai Indrayanti',
            gambarUrl:
                'https://www.travelisto.co.id/wp-content/uploads/2018/11/indrayanti.jpg',
            rating: '⭐ 4.7',
            lokasi: 'Gunungkidul, Yogyakarta',
            deskripsi:
                'Pantai dengan pasir putih yang bersih dan air laut yang jernih.',
          ),
          TempatWisata(
            nama: 'Pantai Krakal',
            gambarUrl:
                'https://wisato.id/wp-content/uploads/2022/08/pantai-krakal-4-scaled.jpg',
            rating: '⭐ 4.6',
            lokasi: 'Gunungkidul, Yogyakarta',
            deskripsi:
                'Pantai yang terkenal dengan pasir putihnya dan pemandangan bawah laut yang indah.',
          ),
          TempatWisata(
            nama: 'Pantai Sundak',
            gambarUrl:
                'https://travelspromo.com/wp-content/uploads/2021/06/Keindahan-Pantai-Sundak-dengan-Batu-Karangnya.-Foto-Gmap-Wisata-Jogja.jpg',
            rating: '⭐ 4.4',
            lokasi: 'Gunungkidul, Yogyakarta',
            deskripsi:
                'Pantai yang unik dengan perpaduan pasir putih dan karang.',
          ),
          TempatWisata(
            nama: 'Pantai Baron',
            gambarUrl:
                'https://www.dejogja.co.id/wp-content/uploads/2024/11/30.-2.-Wisata-Alam-Pantai-Baron-yang-Indah.jpg',
            rating: '⭐ 4.5',
            lokasi: 'Gunungkidul, Yogyakarta',
            deskripsi:
                'Pantai dengan muara sungai yang unik dan pemandangan perahu tradisional.',
          ),
        ],
      ),
      KategoriWisata(
        nama: 'Wisata Urban',
        icon: Icons.location_city,
        gambarUrl:
            'https://www.shutterstock.com/image-vector/cartoon-summer-city-street-landscape-260nw-2402451251.jpg',
        daftarTempat: [
          TempatWisata(
            nama: 'Jalan Malioboro',
            gambarUrl:
                'https://asset.kompas.com/crops/NjiSbW6Z-QuCfAY8lQmP68AImCM=/0x0:749x500/1200x800/data/photo/2022/05/16/62822daaa7f76.png',
            rating: '⭐ 4.6',
            lokasi: 'Yogyakarta',
            deskripsi:
                'Jalan legendaris di pusat kota Yogyakarta yang menjadi ikon wisata belanja dan kuliner.',
          ),
          TempatWisata(
            nama: 'Keraton Yogyakarta',
            gambarUrl:
                'https://static.promediateknologi.id/crop/0x0:0x0/0x0/webp/photo/p2/11/2023/11/26/Yogya-3023078034.jpg',
            rating: '⭐ 4.7',
            lokasi: 'Yogyakarta',
            deskripsi:
                'Istana resmi Kesultanan yang masih dihuni Sultan dan menyimpan berbagai warisan budaya Jawa.',
          ),
          TempatWisata(
            nama: 'Taman Sari',
            gambarUrl:
                'https://asset.kompas.com/crops/Y5S_hd-Jn2cuaKYtOfN4ASXnM2Y=/0x0:1000x667/1200x800/data/photo/2022/03/13/622e12c85befb.jpg',
            rating: '⭐ 4.6',
            lokasi: 'Yogyakarta',
            deskripsi:
                'Taman bekas tempat pemandian Sultan dengan arsitektur unik perpaduan gaya Jawa dan Eropa.',
          ),
          TempatWisata(
            nama: 'Alun-Alun Selatan',
            gambarUrl:
                'https://visitingjogja.jogjaprov.go.id/wp-content/uploads/2021/02/170694033_473241550780871_858495986566598445_n.jpg',
            rating: '⭐ 4.5',
            lokasi: 'Yogyakarta',
            deskripsi:
                'Alun-alun yang terkenal dengan permainan masangin (melewati dua pohon beringin dengan mata tertutup).',
          ),
          TempatWisata(
            nama: 'Benteng Vredeburg',
            gambarUrl:
                'https://kebudayaan.jogjakota.go.id/assets/instansi/kebudayaan/gallery/page_20210729_061901.jpg',
            rating: '⭐ 4.4',
            lokasi: 'Yogyakarta',
            deskripsi:
                'Benteng peninggalan Belanda yang kini berfungsi sebagai museum.',
          ),
        ],
      ),
      KategoriWisata(
        nama: 'Gunung & Alam',
        icon: Icons.landscape,
        gambarUrl:
            'https://www.static-src.com/wcsstore/Indraprastha/images/catalog/full/catalog-image/98/MTA-179072332/no_brand_lukisan_sungai_dan_gunung-_pemandangan_alam_yang_memukau_dan_menenangkan_full05_fya6d3as.jpg',
        daftarTempat: [
          TempatWisata(
            nama: 'Gunung Merapi',
            gambarUrl:
                'https://gudegbagong.com/wp-content/uploads/2023/03/7-Fakta-Tentang-Gunung-Merapi-di-Jogja-dan-Jawa-Tengah.jpg',
            rating: '⭐ 4.8',
            lokasi: 'Sleman, Yogyakarta',
            deskripsi:
                'Gunung berapi aktif yang menjadi ikon Yogyakarta. Menawarkan pendakian, jeep tour, dan museum sisa erupsi.',
          ),
          TempatWisata(
            nama: 'Kaliurang',
            gambarUrl:
                'https://www.yogyes.com/id/yogyakarta-tourism-object/nature-and-outdoor/kaliurang/1.jpg',
            rating: '⭐ 4.6',
            lokasi: 'Sleman, Yogyakarta',
            deskripsi:
                'Kawasan wisata di lereng Gunung Merapi dengan udara sejuk dan pemandangan hijau.',
          ),
          TempatWisata(
            nama: 'Hutan Pinus Mangunan',
            gambarUrl:
                'https://visitingjogja.jogjaprov.go.id/wp-content/uploads/2020/03/288.jpg',
            rating: '⭐ 4.7',
            lokasi: 'Bantul, Yogyakarta',
            deskripsi:
                'Hutan pinus yang asri dengan berbagai spot foto kreatif dan udara sejuk.',
          ),
          TempatWisata(
            nama: 'Bukit Bintang',
            gambarUrl:
                'https://yogjo.com/wp-content/uploads/2020/03/bukit-bintang-jogja.jpg',
            rating: '⭐ 4.5',
            lokasi: 'Gunungkidul, Yogyakarta',
            deskripsi:
                'Bukit yang menawarkan pemandangan bintang yang jelas di malam hari karena jauh dari polusi cahaya.',
          ),
          TempatWisata(
            nama: 'Kebun Teh Nglinggo',
            gambarUrl:
                'https://tripjogja.co.id/wp-content/uploads/2016/04/Kebun-Teh-Nglinggo-Kulonprogo.jpg',
            rating: '⭐ 4.4',
            lokasi: 'Kulon Progo, Yogyakarta',
            deskripsi:
                'Perkebunan teh dengan pemandangan hijau yang menyejukkan dan udara yang segar.',
          ),
        ],
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header dengan gambar background
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  'https://images.tokopedia.net/img/KRMmCm/2022/6/16/56b7b2bc-aeab-4fe9-bb3b-b97ce6ccef67.jpg',
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.3),
                    Colors.black.withOpacity(0.6),
                  ],
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Daftar Tempat Wisata Jogja',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black.withOpacity(0.5),
                              offset: const Offset(2, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Jelajahi keindahan Yogyakarta',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                          shadows: [
                            Shadow(
                              color: Colors.black.withOpacity(0.5),
                              offset: const Offset(1, 1),
                              blurRadius: 3,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // List kategori dengan gambar
          Expanded(
            child: Container(
              color: Colors.grey[100],
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: kategoriList.length,
                itemBuilder: (context, index) {
                  return KategoriCard(kategori: kategoriList[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class KategoriCard extends StatelessWidget {
  final KategoriWisata kategori;

  const KategoriCard({super.key, required this.kategori});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ListTempatWisata(kategori: kategori),
              ),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              // Background image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  kategori.gambarUrl,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: Colors.grey[300],
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.image_not_supported, size: 40),
                    );
                  },
                ),
              ),
              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                  ),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            kategori.icon,
                            color: Colors.blue[700],
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                kategori.nama,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${kategori.daftarTempat.length} tempat wisata',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_forward,
                            color: Colors.blue[700],
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ListTempatWisata extends StatelessWidget {
  final KategoriWisata kategori;

  const ListTempatWisata({super.key, required this.kategori});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          kategori.nama,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: kategori.daftarTempat.length,
        itemBuilder: (context, index) {
          return CardTempatWisata(tempat: kategori.daftarTempat[index]);
        },
      ),
    );
  }
}

class CardTempatWisata extends StatelessWidget {
  final TempatWisata tempat;

  const CardTempatWisata({super.key, required this.tempat});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailTempatWisata(tempat: tempat),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  tempat.gambarUrl,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey[200],
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey[200],
                      child: const Icon(Icons.image_not_supported),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tempat.nama,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      tempat.rating,
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 14,
                          color: Colors.red[400],
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            tempat.lokasi,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailTempatWisata extends StatelessWidget {
  final TempatWisata tempat;

  const DetailTempatWisata({super.key, required this.tempat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          tempat.nama,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              tempat.gambarUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  width: double.infinity,
                  height: 250,
                  color: Colors.grey[300],
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 250,
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(Icons.image_not_supported, size: 60),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tempat.nama,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(tempat.rating, style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 16),
                      Icon(Icons.location_on, color: Colors.red[400]),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          tempat.lokasi,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  const Text(
                    'Deskripsi',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    tempat.deskripsi,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[800],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
