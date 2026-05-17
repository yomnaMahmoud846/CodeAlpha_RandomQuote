// import 'dart:math';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: const QuoteScreen(),
//     );
//   }
// }

// class QuoteScreen extends StatefulWidget {
//   const QuoteScreen({super.key});

//   @override
//   State<QuoteScreen> createState() => _QuoteScreenState();
// }

// class _QuoteScreenState extends State<QuoteScreen> {

//   List<Map<String, String>> quotes = [
//     {"text": "Stay hungry, stay foolish", "author": "Steve Jobs"},
//     {"text": "Be yourself; everyone else is taken", "author": "Oscar Wilde"},
//     {"text": "Do what you can, with what you have", "author": "Theodore Roosevelt"},
//     {"text": "Success is not final, failure is not fatal", "author": "Winston Churchill"},
//     {"text": "Believe you can and you're halfway there", "author": "Theodore Roosevelt"},
//   ];

//   int currentIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     getRandomQuote();
//   }

//   void getRandomQuote() {
//     final random = Random();
//     setState(() {    
//       currentIndex = random.nextInt(quotes.length);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final quote = quotes[currentIndex];

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Quote Generator"),
//         centerTitle: true,
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [

//             /// 🟣 Quote Card
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               elevation: 5,
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   children: [
//                     Text(
//                       '"${quote["text"]}"',
//                       textAlign: TextAlign.center,
//                       style: const TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const SizedBox(height: 15),
//                     Align(
//                       alignment: Alignment.centerRight,
//                       child: Text(
//                         "- ${quote["author"]}",
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontStyle: FontStyle.italic,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             const SizedBox(height: 30),

//             /// 🔘 Button
//             ElevatedButton(
//               onPressed: getRandomQuote,
//               child: const Text("New Quote"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:randomquote/randomQuots/randomquots.dart';

void main() {
  runApp(myApp());
}

class myApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Randomquots(),
    );
  }
}
