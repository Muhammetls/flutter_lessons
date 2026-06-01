import 'package:flutter/material.dart';
import 'package:flutter_lessons/pages/tabbar_page.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  int _currentIndex = 0;

  // Страницы для каждого таба
  final List<Widget> _pages = [
    const TabbarPage(),
    const TvTab(),
    const Center(
      child: Text(
        'Following',
        style: TextStyle(color: Colors.white, fontSize: 24),
      ),
    ),
    const Center(
      child: Text(
        'Profile',
        style: TextStyle(color: Colors.white, fontSize: 24),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Row(
          children: const [
            Icon(Icons.play_arrow, color: Colors.green, size: 20),
            SizedBox(width: 10),
            Text(
              'Horjuntv',
              style: TextStyle(color: Colors.white, fontSize: 25),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings, color: Colors.white),
          ),
        ],
      ),
      // Переключаем страницы по индексу
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        showSelectedLabels: true,
        backgroundColor: const Color.fromARGB(255, 14, 22, 27),
        // ✅ Без этих двух строк иконки не отображаются
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed, // нужно при 4+ элементах
        onTap: (index) {
          setState(() {
            _currentIndex = index; // ✅ переключение страниц
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.tv), label: 'Tv Channels'),
          BottomNavigationBarItem(
            icon: Icon(Icons.playlist_add),
            label: 'Following',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// Вынесли домашний таб отдельно + добавили скролл

class TvTab extends StatelessWidget {
  const TvTab({super.key});

  @override
  Widget build(BuildContext context) {
    final channels = [
      {'title': 'Altyn Asyr', 'image': 'assets/images/altyn asyr.jpg'},
      {'title': 'Yaslyk', 'image': 'assets/images/yaslyk.jpg'},
      {'title': 'Miras', 'image': 'assets/images/miras.jpg'},
      {'title': 'Turkmenistan', 'image': 'assets/images/turkmenistan.jpg'},
      {'title': 'Owaz', 'image': 'assets/images/owaz.jpg'},
      {'title': 'Asgabat', 'image': 'assets/images/ashgabat.jpg'},
      {'title': 'Turkmen Sport', 'image': 'assets/images/turkmen.jpg'},
      {'title': 'Arkadag', 'image': 'assets/images/arkadag.jpg'},
      {'title': 'Матч ТВ HD', 'image': 'assets/images/match.jpg'},
      {'title': 'Futbol 1', 'image': 'assets/images/futbol1.jpg'},
      {'title': 'Futbol 2', 'image': 'assets/images/futbol2.jpg'},
      {'title': 'Futbol 3', 'image': 'assets/images/futbol3.jpg'},
      {'title': 'Futbol HD', 'image': 'assets/images/futbolhd.jpg'},
      {'title': 'Futbol TV', 'image': 'assets/images/futboltv.jpg'},
      {'title': 'Idman', 'image': 'assets/images/idman.jpg'},
      {'title': 'Varzish', 'image': 'assets/images/varzish.jpg'},
      {'title': 'CBC Sport', 'image': 'assets/images/cbcsport.jpg'},
      {'title': 'TRT Spor', 'image': 'assets/images/trtspor.jpg'},
      {'title': 'Sport UZ', 'image': 'assets/images/sportuz.jpg'},
      {'title': 'Q Sport', 'image': 'assets/images/qsport.jpg'},
      {'title': 'NTV', 'image': 'assets/images/ntv.jpg'},
      {'title': 'CTC', 'image': 'assets/images/ctc.jpg'},
      {'title': 'Domashniy', 'image': 'assets/images/domasniy.jpg'},
      {'title': 'Mir 24', 'image': 'assets/images/mir24.jpg'},
      {'title': 'REN TV', 'image': 'assets/images/ren2.jpg'},
      {'title': 'TNT', 'image': 'assets/images/tnt.jpg'},
      {'title': 'Pyatnitsa', 'image': 'assets/images/pytnisa.jpg'},
      {'title': 'Indiyskoe', 'image': 'assets/images/indiyskoe.jpg'},
      {'title': 'Kinomiks', 'image': 'assets/images/kinomiks.jpg'},
      {'title': 'Muzhskoe', 'image': 'assets/images/muzhskoe.jpg'},
      {'title': 'Rodnoe', 'image': 'assets/images/rodnoe.jpg'},
      {'title': 'Mult HD', 'image': 'assets/images/multhd.jpg'},
      {'title': 'TRT Cocuk', 'image': 'assets/images/trtcocuk.jpg'},
      {'title': 'Kanal 7', 'image': 'assets/images/kanal7.jpg'},
      {'title': 'Show TV', 'image': 'assets/images/show.jpg'},
       {'title': 'ATV', 'image': 'assets/images/atv.jpg'},
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Column(
        children: List.generate((channels.length / 2).ceil(), (rowIndex) {
          final left = channels[rowIndex * 2];
          final right = (rowIndex * 2 + 1 < channels.length)
              ? channels[rowIndex * 2 + 1]
              : null;

          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Expanded(child: _buildCard(left)),
                const SizedBox(width: 8),
                Expanded(
                  child: right != null ? _buildCard(right) : const SizedBox(),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCard(Map<String, String> channel) {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ✅ Логотип
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 2),
              child: Image.asset(
                channel['image']!,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.tv,
                  color: Colors.grey,
                  size: 36,
                ),
              ),
            ),
          ),
          // ✅ Название снизу
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              channel['title']!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
