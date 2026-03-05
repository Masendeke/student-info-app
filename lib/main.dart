import 'package:flutter/material.dart';
//import 'package:flutter/foundation.dart'; // For ChangeNotifier
//import 'package:provider/provider.dart';
// ignore: unused_import
import 'viewmodels/student_viewmodel.dart';
// ignore: unused_import
import 'views/student_view.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Info App',

      theme: ThemeData(
        primarySwatch: Colors.green,

        // APP BAR THEME
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),

        // BUTTON THEME
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(15),
            minimumSize: const Size(100, 40),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),

        // TEXT THEME
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 20),
          bodyMedium: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      ),

      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String studentName = "Mpho";
  String favoriteSubject ="TPG316C";
  int subjectIndex = 0;
  void changeSubject(){
    setState(() {
      favoriteSubject = "SOD316C";
    });
  }

  final List<String> subjects = [
    "TPG316C",
   "SOD316C",
    "CMN316C",
   "ITS316C"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Student Card"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // ignore: avoid_print
              print("Settings pressed");
            },
          ),
        ],
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                StudentInfoCard(
                  studentName: studentName,
                  favoriteSubject: subjects[subjectIndex],
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        subjectIndex =
                            (subjectIndex + 1) % subjects.length;
                      });
                    },
                    child: const Text("Change Subject"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // ignore: avoid_print
          print("FAB pressed");
        },
        child: const Icon(Icons.add),
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

class StudentInfoCard extends StatelessWidget {
  const StudentInfoCard({
    super.key,
    required this.studentName,
    required this.favoriteSubject,
  });

  final String studentName;
  final String favoriteSubject;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.blue,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Text(
            "Student Name: $studentName",
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: 10),
          Text(
            "Favorite Subject: $favoriteSubject",
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}