import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurpleAccent),
      ),
      home: Mod4Ass(),
    );
  }
}

class Mod4Ass extends StatefulWidget {
  const Mod4Ass({super.key});

  @override
  State<Mod4Ass> createState() => _Mod4AssState();
}

class _Mod4AssState extends State<Mod4Ass> {
  String profileImage =
      "https://images.unsplash.com/photo-1599566150163-29194dcaad36?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Center(
          child: Column(
            spacing: 12,
            children: [
              ProfileImage(),
              nameText(),
              subText(),
              aboutText(),
              DisplayCard(
                titleText: 'Location Text',
                subTitleText: 'Chittagong, Bangladesh',
                skillText: 'Flutter, Python, PHP',
                cardBGColor: Colors.deepPurple.shade50,
                titleTextColor: Colors.deepPurple,
                iconBoxColor: Colors.deepPurple,
                leadingIcon: Icons.place,
              ),
              DisplayCard(
                cardBGColor: Colors.green.shade50,
                titleTextColor: Colors.green,
                titleText: 'Education',
                subTitleText: 'B.Sc In CSE',
                skillText: 'Port City Internation University',
                iconBoxColor: Colors.green,
                leadingIcon: Icons.school,
              ),
              DisplayCard(
                cardBGColor: Colors.blue.shade50,
                titleTextColor: Colors.blue,
                titleText: 'Skills',
                subTitleText: 'Web, Flutter Development',
                skillText: 'PHP. Flutter. Python, Procurement',
                iconBoxColor: Colors.blue,
                leadingIcon: Icons.code,
              ),
              Text(
                'Connect With Me',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(60),
                        ),
                        child: Icon(
                          Icons.facebook_outlined,
                          size: 45,
                          color: Colors.white,
                        ),
                      ),
                      Text('Facebook'),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(60),
                        ),
                        child: Icon(Icons.code, size: 45, color: Colors.white),
                      ),
                      Text('Github'),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.redAccent.shade700,
                          borderRadius: BorderRadius.circular(60),
                        ),
                        child: Icon(Icons.email, size: 45, color: Colors.white),
                      ),
                      Text('Email'),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Text aboutText() {
    return Text('''    Love building mobile app with flutter. 
     Learning new things every day and 
                     enjoy learning.
              ''', style: TextStyle(fontSize: 20));
  }

  Text subText() {
    return Text(
      'Flutter Beginner and Future App Developer',
      style: TextStyle(color: Colors.deepPurple, fontSize: 20),
    );
  }

  Text nameText() {
    return Text(
      'Abdullah Mohammad Galib',
      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
    );
  }

  AppBar myAppBar() {
    return AppBar(
      title: Text('My Profile', style: TextStyle(fontWeight: FontWeight.bold)),
      backgroundColor: Colors.deepPurpleAccent,
      foregroundColor: Colors.white,
      centerTitle: true,
    );
  }

  ClipRRect ProfileImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(150),
      child: SizedBox(
        height: 150,
        width: 150,
        child: Image.network(profileImage, fit: BoxFit.cover),
      ),
    );
  }
}

class DisplayCard extends StatefulWidget {
  DisplayCard({
    super.key,
    required this.cardBGColor,
    required this.titleTextColor,
    required this.titleText,
    required this.subTitleText,
    this.skillText,
    required this.iconBoxColor,
    required this.leadingIcon,
  });

  final Color cardBGColor;
  final Color titleTextColor;
  final String titleText;
  final String subTitleText;
  final Color iconBoxColor;
  final IconData leadingIcon;
  String? skillText;

  @override
  State<DisplayCard> createState() => _DisplayCardState();
}

class _DisplayCardState extends State<DisplayCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Container(
        height: 100,
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: widget.cardBGColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  color: widget.iconBoxColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(widget.leadingIcon, color: Colors.white, size: 50),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.titleText,
                      style: TextStyle(
                        color: widget.titleTextColor,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(widget.subTitleText, style: TextStyle(fontSize: 18)),
                    Text(
                      widget.skillText?.isNotEmpty == true
                          ? widget.skillText!
                          : '',
                      style: TextStyle(fontSize: 18),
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
