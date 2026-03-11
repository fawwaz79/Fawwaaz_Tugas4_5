import 'package:flutter/material.dart';

void main() {
  runApp(const JelajahNusantaraApp());
}

class JelajahNusantaraApp extends StatelessWidget {
  const JelajahNusantaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jelajah Nusantara',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: const Color(0xfff7f5fb),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final menus = [
      {
        'title': 'Destinasi Populer',
        'subtitle': 'Tempat wisata terbaik di Indonesia',
        'image': 'assets/destinasi.jpeg',
        'page': const DefaultListPage(),
      },
      {
        'title': 'Kuliner Nusantara',
        'subtitle': 'Makanan khas dari berbagai daerah',
        'image': 'assets/kuliner.png',
        'page': const BuilderListPage(),
      },
      {
        'title': 'Jadwal Festival',
        'subtitle': 'Agenda budaya dan wisata menarik',
        'image': 'assets/festival.jpg',
        'page': const SeparatedListPage(),
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isSmall = constraints.maxWidth < 380;
            final horizontal = isSmall ? 16.0 : 20.0;

            return ListView(
              padding: EdgeInsets.fromLTRB(horizontal, 14, horizontal, 24),
              children: [
                const Center(
                  child: Text(
                    'Jelajah Nusantara',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    image: const DecorationImage(
                      image: AssetImage('assets/idn.webp'),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x22000000),
                        blurRadius: 16,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 170),
                    padding: EdgeInsets.all(isSmall ? 18 : 22),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      color: Colors.black.withOpacity(0.35),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Temukan inspirasi perjalananmu',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isSmall ? 20 : 22,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Jelajahi wisata, kuliner, festival, dan berbagai pilihan menarik dari Indonesia.',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.95),
                            fontSize: isSmall ? 13 : 14,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Kategori',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 14),
                ...menus.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: MenuCard(
                      title: item['title'] as String,
                      subtitle: item['subtitle'] as String,
                      imagePath: item['image'] as String,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => item['page'] as Widget,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final VoidCallback onTap;

  const MenuCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 3,
      shadowColor: Colors.black12,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              ListThumb(path: imagePath, width: 74, height: 74, radius: 18),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_ios_rounded, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class ListThumb extends StatelessWidget {
  final String path;
  final double width;
  final double height;
  final double radius;

  const ListThumb({
    super.key,
    required this.path,
    this.width = 72,
    this.height = 72,
    this.radius = 18,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.asset(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: width,
          height: height,
          color: const Color(0xfff3efff),
          alignment: Alignment.center,
          child: const Icon(
            Icons.image_not_supported_outlined,
            color: Colors.deepPurple,
          ),
        ),
      ),
    );
  }
}

class DefaultListPage extends StatelessWidget {
  const DefaultListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final wisataList = [
      {
        'nama': 'Gunung Bromo',
        'lokasi': 'Jawa Timur',
        'gambar': 'assets/bromo.webp',
      },
      {
        'nama': 'Danau Toba',
        'lokasi': 'Sumatera Utara',
        'gambar': 'assets/toba.webp',
      },
      {
        'nama': 'Pantai Kuta',
        'lokasi': 'Bali',
        'gambar': 'assets/pantaikuta.webp',
      },
      {
        'nama': 'Raja Ampat',
        'lokasi': 'Papua Barat',
        'gambar': 'assets/rajaampat.jpg',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Destinasi Populer')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const PageIntro(
            title: 'Tempat Wisata Pilihan',
            subtitle:
                'Temukan beberapa destinasi wisata unggulan yang wajib masuk daftar liburanmu.',
          ),
          const SizedBox(height: 14),
          ...wisataList.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: InfoCard(
                title: item['nama'] as String,
                subtitle: item['lokasi'] as String,
                imagePath: item['gambar'] as String,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BuilderListPage extends StatelessWidget {
  const BuilderListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final kulinerList = [
      {
        'nama': 'Rendang',
        'asal': 'Sumatera Barat',
        'rating': '4.9',
        'gambar': 'assets/rendang.jpg',
      },
      {
        'nama': 'Pempek',
        'asal': 'Palembang',
        'rating': '4.8',
        'gambar': 'assets/pempek.jpeg',
      },
      {
        'nama': 'Gudeg',
        'asal': 'Yogyakarta',
        'rating': '4.7',
        'gambar': 'assets/gudeg.jpg',
      },
      {
        'nama': 'Rawon',
        'asal': 'Jawa Timur',
        'rating': '4.8',
        'gambar': 'assets/rawon.png',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Kuliner Nusantara')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: PageIntro(
              title: 'Rekomendasi Kuliner',
              subtitle:
                  'Nikmati ragam makanan khas dari berbagai daerah di Indonesia.',
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: kulinerList.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final item = kulinerList[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: LinearGradient(
                      colors: index.isEven
                          ? [const Color(0xFFFFF7ED), Colors.white]
                          : [const Color(0xFFECFDF5), Colors.white],
                    ),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    leading: ListThumb(
                      path: item['gambar'] as String,
                      width: 72,
                      height: 72,
                      radius: 16,
                    ),
                    title: Text(
                      item['nama'] as String,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Asal: ${item['asal']}   •   Rating: ${item['rating']}',
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class SeparatedListPage extends StatelessWidget {
  const SeparatedListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final eventList = [
      {
        'nama': 'Pesta Kesenian Bali',
        'tanggal': '20 Juli 2026',
        'gambar': 'assets/pestabali.jpeg',
      },
      {
        'nama': 'Jember Fashion Carnival',
        'tanggal': '28 Juli 2026',
        'gambar': 'assets/jember.webp',
      },
      {
        'nama': 'Festival Lembah Baliem',
        'tanggal': '5 Agustus 2026',
        'gambar': 'assets/baliem.jpg',
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Festival')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: PageIntro(
              title: 'Agenda Acara Budaya',
              subtitle:
                  'Daftar acara budaya dan festival menarik yang bisa kamu kunjungi tahun ini.',
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: eventList.length,
              padding: const EdgeInsets.all(16),
              separatorBuilder: (_, __) => const Divider(height: 12),
              itemBuilder: (context, index) {
                final item = eventList[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 8,
                  ),
                  leading: ListThumb(
                    path: item['gambar'] as String,
                    width: 72,
                    height: 72,
                    radius: 16,
                  ),
                  title: Text(
                    item['nama'] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(item['tanggal'] as String),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class PageIntro extends StatelessWidget {
  final String title;
  final String subtitle;

  const PageIntro({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 14.5,
            color: Colors.grey.shade700,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class InfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;

  const InfoCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: ListThumb(path: imagePath, width: 78, height: 78, radius: 16),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
