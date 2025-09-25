import 'package:adstack/widgets/calendar_box.dart';
import 'package:flutter/material.dart';
import 'package:adstack/widgets/anniversary_box.dart';
import 'package:adstack/data/data.dart';

class RightSidebar extends StatelessWidget {
  const RightSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 8,
      child: SafeArea(
        child: SingleChildScrollView( 
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              CalendarBox(),
              const SizedBox(height: 20),
              CelebrationBox<Birthday>(
                title: "Birthday",
                items: birthdayList,
                isBirthday: true,
                onPressed: () {},
              ),
              const SizedBox(height: 16),
              CelebrationBox<Anniversary>(
                title: "Anniversary",
                items: anniversaryList,
                isBirthday: false,
                onPressed: () {},
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
