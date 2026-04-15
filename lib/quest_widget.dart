import 'package:flutter/material.dart';

// Struktur data terorganisir untuk Quest
class Quest {
  final String title;
  final String reward;

  Quest({required this.title, required this.reward});
}

class QuestWidget extends StatelessWidget {
  final Quest quest;

  const QuestWidget({super.key, required this.quest});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Menampilkan notifikasi SnackBar saat di klik
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Memulai Quest: ${quest.title}!'),
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.deepPurpleAccent,
          ),
        );
      },
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.grey.withAlpha(14),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.black.withAlpha(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(14),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.purpleAccent.withAlpha(30),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.task_alt, color: Colors.purpleAccent, size: 48),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quest.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      quest.reward,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}