import 'package:flutter/material.dart';
import 'package:adstack/widgets/sidebar.dart';
import 'package:adstack/widgets/topbar.dart';
import 'package:adstack/widgets/project_box.dart';
import 'package:adstack/widgets/creator_box.dart';
import 'package:adstack/widgets/right_side_bar.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      endDrawer: const RightSidebar(),
      body: Column(
        children: [
          const Topbar(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left content (boxes, charts)
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        // Make the top part scrollable
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: const LinearGradient(
                                colors: [Colors.purple, Colors.blue],
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                "Top Rating Project",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Make the grid scrollable vertically
                        Expanded(
                          child: GridView.count(
                            crossAxisCount:
                                MediaQuery.of(context).size.width > 400 ? 2 : 1,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            children: [
                              ProjectBox(),
                              CreatorBox(),
                              // Make the graph fill the cell
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: Colors.white,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.asset(
                                    'asset/image/graph.jpeg',
                                    fit: BoxFit
                                        .contain, // this makes it fill the cell
                                    width: double.infinity,
                                    height: double.infinity,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
