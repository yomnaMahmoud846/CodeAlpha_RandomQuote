import 'dart:math';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:randomquote/models/quotesmodel.dart';
import 'package:randomquote/widgets/share_copy.dart';
import 'package:randomquote/widgets/text.dart';

class Randomquots extends StatefulWidget {
  const Randomquots({super.key});

  @override
  State<Randomquots> createState() => _QuotsState();
}

class _QuotsState extends State<Randomquots> {
  List<Quotesmodel> quotes = [
    Quotesmodel(text: "Stay hungry, stay foolish ", writer: "Steve Jobs     "),
    Quotesmodel(
      text: "Be yourself; everyone else is taken ",
      writer: "Oscar Wilde     ",
    ),
    Quotesmodel(
      text: "Do what you can, with what you have",
      writer: "Theodore Roosevelt     ",
    ),
    Quotesmodel(
      text: "Success is not final, failure is not fatal",
      writer: "Winston Churchill     ",
    ),
    Quotesmodel(
      text: "Believe you can and you're halfway there",
      writer: "Theodore Roosevelt     ",
    ),
  ];

  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    getrandom();
  }

  ///getrandom function
  void getrandom() {
    final random = Random();
    setState(() {
      currentIndex = random.nextInt(quotes.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    final quote = quotes[currentIndex];
    return Scaffold(
      ///appbar
      appBar: AppBar(
        backgroundColor: Color(0xffd6c9c4),
        centerTitle: true,
        leading: Icon(Icons.menu),

        title: Textt(
          text: "Quote Generator",
          size: 25,
          fontwight: FontWeight.w400,
        ),

        actions: [Icon(Icons.favorite_outline_rounded), Gap(20)],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        fixedColor: Color(0xff745a67),
        unselectedItemColor: Color(0xff745a67),
        showUnselectedLabels: true,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "favorites",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "settings",
          ),
        ],
      ),
      backgroundColor: Color(0xffd6c9c4),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Gap(70),

            ///text
            Textt(
              text: "Inspire ,  Reflecct , Grow",
              size: 14,
              color: Color(0xff745a67),
            ),

            Gap(120),

            ///card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Card(
                elevation: 4,

                shadowColor: Colors.grey,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 40,
                      ),
                      child: Textt(
                        text: quote.text,
                        size: 30,
                        fontwight: FontWeight.w500,
                      ),
                    ),

                    Align(
                      alignment: Alignment.bottomRight,
                      child: Textt(text: quote.writer, size: 18),
                    ),

                    Gap(40),
                  ],
                ),
              ),
            ),

            ///icon
            Gap(80),

            ///copy & save & share
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ShareCopy(text: "Share", icon: Icons.share),
                ShareCopy(text: "Save", icon: Icons.bookmark_border_outlined),
                ShareCopy(text: "Copy", icon: Icons.copy),
              ],
            ),

            Gap(40),

            ///btn
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 80),
              child: GestureDetector(
                onTap: getrandom,
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xff745a67),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Gap(10),
                        Textt(text: "NEW QUOTE", color: Colors.white, size: 18),
                        Gap(10),
                        Icon(Icons.refresh, color: Colors.white),
                        Gap(10),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            Gap(20),
          ],
        ),
      ),
    );
  }
}
