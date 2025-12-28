import 'package:flutter/material.dart';
// 1. Brand Icons (FB, GitHub) ගන්න මේක ඕන.
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// 2. Link Open කරන්න මේක ඕන.
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  // 3. Link එක Open කරන Function එක.
  // අපි මේකට URL එක දුන්නම, එයා ඒක Browser එකේ Open කරනවා.
  Future<void> _launchSocialMedia(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.tealAccent,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text('Developer Profile'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60.0,
              backgroundImage: AssetImage('assets/me.jpg'),
              // ඔයාගේ Photo එකක් දාන්න පුළුවන් මෙතනට
              backgroundColor: Colors.blueAccent,
              //child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            SizedBox(height: 20),
            Text(
              'Dinesh Madusanka',
              style: TextStyle(
                fontSize: 30.0,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                fontFamily: 'Pacifico',
              ),
            ),
            Text(
              'Founder - Inflixt Global',
              style: TextStyle(
                fontSize: 20.0,
                color: Colors.grey[700],
                letterSpacing: 2.5,
              ),
            ),

            SizedBox(height: 20),

            // 👇 4. SOCIAL MEDIA BUTTONS ROW
            // අපි මෙතන තමයි අයිකන් ටික පේළියට දාන්නේ.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // --- Facebook ---
                IconButton(
                  icon: FaIcon(FontAwesomeIcons.facebook, color: Colors.blue),
                  iconSize: 40,
                  onPressed: () {
                    _launchSocialMedia(
                      'https://www.facebook.com/your_profile_id',
                    );
                  },
                ),
                SizedBox(width: 10), // අයිකන් අතර පරතරය
                // --- Instagram ---
                IconButton(
                  icon: FaIcon(FontAwesomeIcons.instagram, color: Colors.pink),
                  iconSize: 40,
                  onPressed: () {
                    _launchSocialMedia(
                      'https://www.instagram.com/your_username',
                    );
                  },
                ),
                SizedBox(width: 10),

                // --- GitHub ---
                IconButton(
                  icon: FaIcon(FontAwesomeIcons.github, color: Colors.black),
                  iconSize: 40,
                  onPressed: () {
                    _launchSocialMedia('https://github.com/your_username');
                  },
                ),
                SizedBox(width: 10),

                // --- LinkedIn ---
                IconButton(
                  icon: FaIcon(
                    FontAwesomeIcons.linkedin,
                    color: Colors.blue[800],
                  ),
                  iconSize: 40,
                  onPressed: () {
                    _launchSocialMedia(
                      'https://www.linkedin.com/in/your_profile',
                    );
                  },
                ),
                SizedBox(width: 10),

                // --- YouTube ---
                IconButton(
                  icon: FaIcon(FontAwesomeIcons.youtube, color: Colors.red),
                  iconSize: 40,
                  onPressed: () {
                    _launchSocialMedia('https://www.youtube.com/@your_channel');
                  },
                ),
              ],
            ),

            // 👆 Social Media Row අවසානය
            SizedBox(height: 20),

            // Email Card
            Card(
              margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
              color: Colors.blueAccent,
              child: ListTile(
                leading: Icon(Icons.phone, color: Colors.white),
                title: Text(
                  '+94 77 407 0056',
                  style: TextStyle(color: Colors.white, fontSize: 18.0),
                ),
              ),
            ),
            Card(
              margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
              color: Colors.blueAccent,
              child: ListTile(
                leading: Icon(Icons.email, color: Colors.white),
                title: Text(
                  'hello@dineshmadusanka.dev',
                  style: TextStyle(color: Colors.white, fontSize: 18.0),
                ),
              ),
            ),
            Card(
              margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
              color: Colors.blueAccent,
              child: ListTile(
                leading: Icon(Icons.language, color: Colors.white),
                title: Text(
                  'www.dineshmadusanka.dev',
                  style: TextStyle(color: Colors.white, fontSize: 18.0),
                ),
              ),
            ),
            Card(
              margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 25.0),
              color: Colors.blueAccent,
              child: ListTile(
                leading: Icon(Icons.language, color: Colors.white),
                title: Text(
                  'www.inflixtglobal.com',
                  style: TextStyle(color: Colors.white, fontSize: 18.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
