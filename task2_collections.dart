void main() {
  List<Map<String, dynamic>> students = [
    {"name": "Sara", "score": 91},
    {"name": "Ali", "score": 75},
    {"name": "Mona", "score": 88},
    {"name": "Ali", "score": 82},
    {"name": "Fadi", "score": 95},
    {"name": "May", "score": 78},
    {"name": "John", "score": 92},
    {"name": "Lara", "score": 89},
    {"name": "Sara", "score": 58},
  ];

  Map<String, int> best = {};

  for (var student in students) {
    String name = student["name"];
    int score = student["score"];

    if (!best.containsKey(name)) {
      best[name] = score;
    } else if (score > best[name]!) {
      best[name] = score;
    }
  }

  List<Map<String, dynamic>> result = [];

  for (String name in best.keys) {
    result.add({"name": name, "score": best[name]});
  }

  result.sort((a, b) => b["score"].compareTo(a["score"]));

  print("--- Final List ---");
  for (var student in result) {
    print("Name: ${student["name"]}, Score: ${student["score"]}");
  }
}
