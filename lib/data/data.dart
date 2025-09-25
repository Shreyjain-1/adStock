class Project{
  String name;
  String description;
  String imageUrl;

  Project({required this.name,required this.description,required this.imageUrl});
}
List<Project> projects =[
  Project(
    name: "Technology behind the Blockchain",
    description: "Exploring decentralized ledgers and secure transactions.",
    imageUrl: "https://picsum.photos/200",
  ),
  Project(
    name: "AI in Healthcare",
    description: "Improving patient care with predictive analytics.",
    imageUrl: "https://picsum.photos/200"
  ),
  Project(
    name: "Green Energy Solutions",
    description: "Innovative projects for a sustainable future.",
    imageUrl: "https://picsum.photos/200"
  ),
  Project(
    name: "E-Commerce Platform",
    description: "Scalable shopping platform with personalized recommendations.",
    imageUrl: "https://picsum.photos/200"
  ),
];
class Creator{
  String name;
  num projects;
  num rating;
  Creator({required this.name,required this.projects,required this.rating});
}
List<Creator> creator = [
  Creator(name: "Alice Johnson", projects: 12, rating: 3.8),
  Creator(name: "Bob Smith", projects: 8, rating: 4.5),
  Creator(name: "Charlie Brown", projects: 15, rating: 2.9),
  Creator(name: "Diana Prince", projects: 10, rating: 3.7),
];
class Birthday {
  final String name;
  final String avatarUrl;

  Birthday({required this.name, required this.avatarUrl});
}

class Anniversary {
  final String coupleName;
  final String avatarUrl;

  Anniversary({required this.coupleName, required this.avatarUrl});
}
// Example dummy data
List<Birthday> birthdayList = [
  Birthday(name: "Alice", avatarUrl: "https://i.pravatar.cc/150?img=1"),
  Birthday(name: "Bob", avatarUrl: "https://i.pravatar.cc/150?img=2"),
];

List<Anniversary> anniversaryList = [
  Anniversary(coupleName: "John & Mary", avatarUrl: "https://i.pravatar.cc/150?img=3"),
  Anniversary(coupleName: "Sam & Lily", avatarUrl: "https://i.pravatar.cc/150?img=4"),
  Anniversary(coupleName: "Max & Rose", avatarUrl: "https://i.pravatar.cc/150?img=5"),
];

// lib/data/graph_data.dart

class GraphPoint {
  final double x;
  final double y;

  GraphPoint(this.x, this.y);
}

// Some dummy data
List<GraphPoint> dummyData = [
  GraphPoint(0, 1),
  GraphPoint(1, 3),
  GraphPoint(2, 2),
  GraphPoint(3, 5),
  GraphPoint(4, 3),
  GraphPoint(5, 4),
  GraphPoint(6, 6),
];

