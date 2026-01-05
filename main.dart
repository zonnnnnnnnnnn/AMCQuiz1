import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp( // #1 This is the main app setup where we should set the theme and homepage
    title: 'Week 1 - All 8 Widgets',
    theme: ThemeData(primarySwatch: Colors.teal),
    home: const HomeScreen(),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key}); 
  @override
  Widget build(BuildContext context) => Scaffold( // #2 This is use to create the basic page structure with a body and app bar
    appBar: AppBar(title: const Text('All Widgets')), // #3 This is the header that is made to show the title at the top
    body: Center( // #7 This is added just to make sure everything stays right in the middle of the screen
      child: Container( // #8 Container is used so that you could add some padding around the content
        child: Column( // #6 Column js used because it stack the widgets on top of each other vertically
          children: [
            Row( // #5 Horizontal layout used to align widgets linearly in a side-by-side orientation
              children: [
                const Icon(Icons.star),
                const Text('Flutter'), // #4 This is just a simple widget used to display hte text
              ],
            ),
          ],
        ),
      ),
    ),
  );
}