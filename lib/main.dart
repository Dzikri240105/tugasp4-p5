import 'package:flutter/material.dart';
// Sesuaikan path import di bawah ini jika diperlukan
import 'package:p4_2406169/quest_widget.dart';
import 'package:p4_2406169/widget/chip_widget.dart';
import 'package:p4_2406169/widget/header_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Membuat data dinamis (list of quests)
    final List<Quest> questList = [
      Quest(title: "Memberi Kekuatan", reward: "Kasih aku satu butir jengkol!"),
      Quest(title: "Kalahkan Monster Tidur", reward: "Mendapatkan 500 Gold"),
      Quest(title: "Mencari Air Suci", reward: "HP bertambah 100"),
    ];

    return MaterialApp(
      title: 'survival game',
      // Menghilangkan banner debug di pojok kanan atas (opsional)
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Pasukan Tidur",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 242, 238, 237),
            ),
          ),
          backgroundColor: Colors.deepPurpleAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderWidget(name: "Ebenz", role: "Kuda hitam", level: 555),
              const Row(
                children: [
                  ChipWidget(label: "HP: 300"),
                  SizedBox(width: 8),
                  ChipWidget(label: "MP: 300"),
                  SizedBox(width: 8),
                  ChipWidget(label: "GOLD: 300"),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                "Today's Quest",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
              ),
              const SizedBox(height: 12),
              // Menampilkan daftar quest secara dinamis menggunakan ListView
              Expanded(
                child: ListView.builder(
                  itemCount: questList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: QuestWidget(quest: questList[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
