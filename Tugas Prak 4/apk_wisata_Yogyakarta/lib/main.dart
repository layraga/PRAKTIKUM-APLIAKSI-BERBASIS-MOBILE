import 'package:flutter/material.dart'

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget 
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) 
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tempat Wisata Yogyakarta',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const DaftarTempatWisata(),
    );
  }
}

class KategoriWisata 
  final String nama;
  final IconData icon;
  final List<TempatWisata> daftarTempat;

  KategoriWisata({
    required this.nama,
    required this.icon,
    required this.daftarTempat,
  });
}

class TempatWisata 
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

class DaftarTempatWisata extends StatelessWidget 
  const DaftarTempatWisata({super.key});

  @override
  Widget build(BuildContext context) 
    // Data kategori dengan tempat wisata
    final List<KategoriWisata> kategoriList = [
      KategoriWisata(
        nama: 'Candi',
        icon: Icons.temple_hindu,
        daftarTempat: [
          TempatWisata(
            nama: 'Candi Prambanan',
            gambarUrl
                'https://images.unsplash.com/photo-1596422846543-75c6fc197f07?w=800',
            rating: '⭐ 4.8'
            lokasi: 'Sleman, Yogyakarta'
            deskripsi:
                'Candi Hindu terbesar di Indonesia yang dibangun pada abad ke-9. Kompleks candi ini memiliki arsitektur yang megah dan merupakan salah satu Situs Warisan Dunia UNESCO.',
          ),
          TempatWisata
            nama: 'Candi Borobudur'
            gambarUrl:
                'https://images.unsplash.com/photo-1555993539-1732b0258235?w=800',
            rating: '⭐ 4.9',
            lokasi: 'Magelang, Jawa Tengah',
            deskripsi:
                'Candi Buddha terbesar di dunia yang dibangun pada abad ke-8. Memiliki 2.672 panel relief dan 504 stupa Buddha.',
          ),
          TempatWisata
            nama: 'Candi Ratu Boko'
            gambarUrl:
                'https://images.unsplash.com/photo-1580837119756-563d608dd119?w=800',
            rating: '⭐ 4.7',
            lokasi: 'Prambanan, Yogyakarta',
            deskripsi:
                'Kompleks istana peninggalan kerajaan kuno dengan pemandangan sunset yang spektakuler.',
          ),
        ],
      ),
      KategoriWisata(
        nama: 'Malioboro'
        icon: Icons.shopping_bag,
        daftarTempat: [
          TempatWisata
            nama: 'Jalan Malioboro',
            gambarUrl:
                'https://images.unsplash.com/photo-1598963657198-ab602386f1b4?w=800',
            rating: '⭐ 4.6',
            lokasi: 'Yogyakarta',
            deskripsi:
                'Jalan legendaris di pusat kota Yogyakarta yang menjadi ikon wisata belanja dan kuliner.',
          ),
          TempatWisata(
            nama: 'Beringharjo Market'
            gambarUrl:
                'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=800',
            rating: '⭐ 4.5',
            lokasi: 'Yogyakarta',
            deskripsi:
                'Pasar tradisional tertua di Yogyakarta yang menjual berbagai batik, kerajinan, dan oleh-oleh khas.',
          ),
        ],
      ),
      KategoriWisata
        nama: 'Teks Paragraf Anda',
        icon: Icons.article,
        daftarTempat: [
          TempatWisata(
            nama: 'Keraton Yogyakarta',
            gambarUrl:
                'https://images.unsplash.com/photo-1569249219818-4e4f8e09e485?w=800',
            rating: '⭐ 4.7',
            lokasi: 'Yogyakarta',
            deskripsi:
                'Istana resmi Kesultanan yang masih dihuni Sultan dan menyimpan berbagai warisan budaya Jawa.',
          ),
          TempatWisata(
            nama: 'Taman Sari',
            gambarUrl:
                'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=800',
            rating: '⭐ 4.6',
            lokasi: 'Yogyakarta',
            deskripsi:
                'Taman bekas tempat pemandian Sultan dengan arsitektur unik perpaduan gaya Jawa dan Eropa.',
          ),
          TempatWisata(
            nama: 'Pantai Parangtritis',
            gambarUrl:
                'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=800',
            rating: '⭐ 4.5',
            lokasi: 'Bantul, Yogyakarta',
            deskripsi:
                'Pantai pasir hitam yang terkenal dengan pemandangan sunset yang indah dan legenda Nyi Roro Kidul.',
          ),
        ],
      ),
    ];

    return Scaffold(
      body: Column(
        children: [
          // Header dengan gambar background
          Container
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage
                  'https://images.unsplash.com/photo-1570789210967-2cac24afeb00?w=1200',
                ),
                fit: BoxFit.cover
              ),
            ),
            child: Container
              decoration: BoxDecoration
                gradient: LinearGradient
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: 
                    Colors.black.withOpacity(0.3),
                    Colors.black.withOpacity(0.6)
                  ],
                ),
              ),
              child: SafeArea
                child: Padding
                  padding: const EdgeInsets.all(20)
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text
                        'DaftarTempat_Wisata Jogja'
                        style: TextStyle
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
                          color: Colors.white.withOpacity(0.9)
                          shadows: 
                            Shadow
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
          // List kategori
          Expanded(
            child: Container(
              color: Colors.grey[300],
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

class KategoriCard extends StatelessWidget 
  final KategoriWisata kategori;

  const KategoriCard({super.key, required this.kategori});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.grey[700],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent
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
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(kategori.icon, color: Colors.white, size: 32),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    kategori.nama,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white70
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ListTempatWisata extends StatelessWidget 
  final KategoriWisata kategori

  const ListTempatWisata({super.key, required this.kategori});

  @override
  Widget build(BuildContext context) 
    return Scaffold(
      appBar: AppBar(
        title: Text(kategori.nama, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: kategori.daftarTempat.length
        itemBuilder: (context, index) {
          return CardTempatWisata(tempat: kategori.daftarTempat[index]);
        },
      ),
    );
  }
}

class CardTempatWisata extends StatelessWidget 
  final TempatWisata tempat;

  const CardTempatWisata({super.key, required this.tempat});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16)
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () 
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
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      width: 100,
                      height: 100,
                      color: Colors.grey[300],
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 100,
                      height: 100,
                      color: Colors.grey[300],
                      child: const Icon(Icons.image_not_supported),
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tempat.nama,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      tempat.rating,
                      style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 16,
                          color: Colors.red[400],
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            tempat.lokasi,
                            style: TextStyle(
                              fontSize: 14,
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
              Icon(Icons.arrow_forward_ios, size: 20, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailTempatWisata extends StatelessWidget 
  final TempatWisata tempat;

  const DetailTempatWisata({super.key, required this.tempat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tempat.nama, style: const TextStyle(color: Colors.white))
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white)
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              tempat.gambarUrl,
              width: double.infinity
              height: 300,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) 
                if (loadingProgress == null) return child;
                return Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.grey[300],
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 300,
                  color: Colors.grey[300]
                  child: const Center(
                    child: Icon(Icons.image_not_supported, size: 80),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tempat.nama,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12)
                  Row(
                    children: [
                      Text(tempat.rating, style: const TextStyle(fontSize: 18)),
                      const SizedBox(width: 20),
                      Icon(Icons.location_on, color: Colors.red[400]),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          tempat.lokasi,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 20),
                  const Text(
                    'Deskripsi',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    tempat.deskripsi,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[800],
                      height: 1.6,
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
