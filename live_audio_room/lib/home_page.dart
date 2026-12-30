import 'dart:math';
import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';
import 'live_page.dart';
import 'constants.dart';

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final roomIDTextCtrl =
      TextEditingController(text: Random().nextInt(10000).toString());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A0533), Color(0xFF4A0E6B), Color(0xFF120024)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Colors.pinkAccent, Colors.deepPurpleAccent],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pinkAccent.withOpacity(0.5),
                        blurRadius: 30,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.mic, size: 55, color: Colors.white),
                ),
                const SizedBox(height: 20),
                const Text(
                  'SF Masti',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  'Live Audio Party 🎉',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
                TextButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage())), icon: const Icon(Icons.person, color: Colors.white), label: const Text('My Profile', style: TextStyle(color: Colors.white, fontSize: 18))),
                const SizedBox(height: 40),
                TextField(
                  controller: roomIDTextCtrl,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    labelText: 'Room ID',
                    labelStyle: const TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pinkAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () => join(context, true),
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Start Live',
                        style: TextStyle(fontSize: 18)),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white54),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () => join(context, false),
                    icon: const Icon(Icons.headphones),
                    label: const Text('Join Live',
                        style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void join(BuildContext context, bool isHost) {
    if (ZegoUIKitPrebuiltLiveAudioRoomController()
        .minimize
        .isMinimizing) {
      ZegoUIKitPrebuiltLiveAudioRoomController()
          .minimize
          .restore(context, withSafeArea: true);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LivePage(
          roomID: roomIDTextCtrl.text.trim(),
          isHost: isHost,
          layoutMode: LayoutMode.defaultLayout,
        ),
      ),
    );
  }
}
class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF7B1FA2), Color(0xFFE91E63)])),
        child: SafeArea(child: SingleChildScrollView(child: Column(children: [
          Align(alignment: Alignment.centerLeft, child: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context))),
          Container(padding: const EdgeInsets.all(4), decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white), child: const CircleAvatar(radius: 55, backgroundColor: Colors.deepPurple, child: Icon(Icons.person, size: 60, color: Colors.white))),
          const SizedBox(height: 12),
          const Text('SF sawon', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
          const Text('ID: 75790', style: TextStyle(color: Colors.white70, fontSize: 15)),
          const SizedBox(height: 10),
          OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white)), child: const Text('Edit profile')),
          const SizedBox(height: 20),
          const Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            Column(children: [Text('128', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), Text('Following', style: TextStyle(color: Colors.white70))]),
            Column(children: [Text('2.4K', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), Text('Followers', style: TextStyle(color: Colors.white70))]),
            Column(children: [Text('8.6K', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), Text('Likes', style: TextStyle(color: Colors.white70))]),
          ]),
          const SizedBox(height: 20),
          Container(margin: const EdgeInsets.symmetric(horizontal: 16), padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)), child: Column(children: [
            _menu(Icons.account_balance_wallet, Colors.pink, 'My Wallet', 'Coins: 1,250'),
            _menu(Icons.emoji_events, Colors.deepPurple, 'My Level', 'Lv. 12'),
            _menu(Icons.people, Colors.blue, 'Friends', '36 friends'),
            _menu(Icons.settings, Colors.grey, 'Settings', ''),
          ])),
          const SizedBox(height: 30),
        ]))),
      ),
    );
  }
  Widget _menu(IconData icon, Color color, String title, String sub) {
    return ListTile(leading: CircleAvatar(backgroundColor: color, child: Icon(icon, color: Colors.white)), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), trailing: Row(mainAxisSize: MainAxisSize.min, children: [Text(sub, style: const TextStyle(color: Colors.grey)), const Icon(Icons.chevron_right, color: Colors.pink)]), onTap: () {});
  }
}
