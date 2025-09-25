import 'package:flutter/material.dart';
import 'package:adstack/data/data.dart';

class CelebrationBox<T> extends StatelessWidget {
  final String title;
  final List<T> items;
  final bool isBirthday;
  final VoidCallback onPressed;

  const CelebrationBox({
    super.key,
    required this.title,
    required this.items,
    required this.isBirthday,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade400,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title Row
          Row(
            children: [
              const Text("✨", style: TextStyle(fontSize: 18)),
              const SizedBox(width: 4),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 4),
              const Text("✨", style: TextStyle(fontSize: 18)),
            ],
          ),
          const SizedBox(height: 12),

          // Show avatars (image with icon fallback)
          Row(
            children: items.take(3).map((item) {
              String avatar = "";
              if (isBirthday && item is Birthday) {
                avatar = item.avatarUrl;
              } else if (!isBirthday && item is Anniversary) {
                avatar = item.avatarUrl;
              }

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white, // outer circle background
                  child: ClipOval(
                    child: SizedBox(
                      width: 40,
                      height: 40,
                      child: (avatar.isNotEmpty)
                          ? Image.network(
                              avatar,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                // if image fails to load, show icon
                                return Container(
                                  color: Colors.white,
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.grey.shade700,
                                    size: 24,
                                  ),
                                );
                              },
                            )
                          : Container(
                              color: Colors.white,
                              child: Icon(
                                Icons.person,
                                color: Colors.grey.shade700,
                                size: 24,
                              ),
                            ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),

          // Total
          Row(
            children: [
              const Text(
                "Total",
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(width: 8),
              Text(
                items.length.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onPressed,
              icon: const Icon(Icons.send, color: Colors.white),
              label: Text(
                "$title Wishing",
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
