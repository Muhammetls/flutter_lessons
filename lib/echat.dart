import 'package:flutter/material.dart';

class Echat extends StatefulWidget {
  const Echat({super.key});

  @override
  State<Echat> createState() => _EchatState();
}

class _EchatState extends State<Echat> {
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    final List<Widget> gestures = [
      ListView(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/avatars/avatar1.png'),
            ),
            title: Text('David Wayne'),
            subtitle: Text('Thanks a  bunch! have a great day'),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('10:25'),
                SizedBox(height: 5),
                Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '5',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/avatars/avatar2.png'),
            ),
            title: Text('Edward Davidson'),
            subtitle: Text('Great thanks so much '),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('22:20 09/05'),
                SizedBox(height: 5),
                Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '12',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/avatars/avatar3.png'),
            ),
            title: Text('Angella Kelly'),
            subtitle: Text('Appreciate it! See you soon'),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('10:45 08/05'),
                SizedBox(height: 5),
                Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '1',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/avatars/avatar4.png'),
            ),
            title: Text('Jean Dare'),
            subtitle: Text('Hooray!'),
            trailing: Text('20:10 05/05'),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/avatars/avatar5.png'),
            ),
            title: Text('Dennis Borer'),
            subtitle: Text('Your order has been succesfully delivered'),
            trailing: Text('17:02 05/05'),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/avatars/avatar1.png'),
            ),
            title: Text('Cayla Rath'),
            subtitle: Text('See you soon'),
            trailing: Text('11:20 05/05'),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/avatars/avatar2.png'),
            ),
            title: Text('Eric Turcotte'),
            subtitle: Text("I'm ready to drop off your delivery"),
            trailing: Text('19:35 02/05'),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/avatars/avatar3.png'),
            ),
            title: Text('Rodolfo Walter'),
            subtitle: Text('Appreciate it! Hope you enjoy it'),
            trailing: Text('07:55 01/05'),
          ),
        ],
      ),
      Center(child: Text('Groups')),
      Center(child: Text('Profile')),
      Center(child: Text('More')),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,

        leading: Padding(
          padding: EdgeInsets.only(left: 12),
          child: Icon(Icons.chat_bubble, color: Colors.white),
        ),

        title: Text("E-Chat", style: TextStyle(color: Colors.white)),

        actions: [
          IconButton(icon: Icon(Icons.search), onPressed: () {}),
          IconButton(icon: Icon(Icons.add), onPressed: () {}),
        ],
      ),
      body: gestures[_currentIndex],

      bottomNavigationBar: buildBottomBar(),
    );
  }

  Widget buildBottomBar() {
    final items = [
      ("assets/chat.png", 'Chats'),
      ("assets/groups.png", 'Groups'),
      ("assets/profile.png", 'Profile'),
      ("assets/menu.png", 'More'),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 255, 254, 254),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) {
          final isSelected = _currentIndex == i;
          return GestureDetector(
            onTap: () => setState(() => _currentIndex = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? const LinearGradient(
                        colors: [Color(0xFF4FC3F7), Color(0xFF1E88E5)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(items[i].$1),
                  const SizedBox(height: 6),
                  Text(
                    items[i].$2,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF9EAAB8),
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
