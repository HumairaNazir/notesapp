import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:notesproject/widgets/app_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = [
    "All",
    "Shopping",
    "Study",
    "Work",
    "Travel",
    "Personal",
  ];

  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('MyNotes')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search Notes...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = selectedCategory == cat;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = cat;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 8),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue : Colors.white,
                      border: Border.all(
                        color: isSelected ? Colors.blue : Colors.grey,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      cat,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      drawer: AppDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   // All possible categories
//   final List<String> categories = [
//     "All",
//     "Shopping",
//     "Study",
//     "Work",
//     "Personal",
//   ];
//
//   // Sample notes
//   final List<Note> allNotes = [
//     Note(
//       title: "Buy Milk",
//       content: "From the grocery store",
//       category: "Shopping",
//       date: "18 Jul",
//     ),
//     Note(
//       title: "Flutter Bloc",
//       content: "Learn bloc pattern",
//       category: "Study",
//       date: "17 Jul",
//     ),
//     Note(
//       title: "Meeting Notes",
//       content: "Client meeting at 3 PM",
//       category: "Work",
//       date: "16 Jul",
//     ),
//     Note(
//       title: "My Thoughts",
//       content: "Write daily journal",
//       category: "Personal",
//       date: "15 Jul",
//     ),
//   ];
//
//   // Initially showing all notes
//   String selectedCategory = "All";
//
//   // Filter notes by selected category
//   List<Note> get filteredNotes {
//     if (selectedCategory == "All") return allNotes;
//     return allNotes.where((note) => note.category == selectedCategory).toList();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("My Notes"),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.add),
//             onPressed: () {
//               // You can navigate to add-note screen here
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Search Bar
//           Padding(
//             padding: const EdgeInsets.all(10.0),
//             child: TextField(
//               decoration: InputDecoration(
//                 prefixIcon: Icon(Icons.search),
//                 hintText: 'Search notes...',
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//           ),
//
//           // Category Tabs
//           SizedBox(
//             height: 40,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: categories.length,
//               itemBuilder: (context, index) {
//                 final cat = categories[index];
//                 final isSelected = selectedCategory == cat;
//
//                 return GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       selectedCategory = cat;
//                     });
//                   },
//                   child: Container(
//                     margin: EdgeInsets.symmetric(horizontal: 8),
//                     padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: isSelected ? Colors.blue : Colors.grey[300],
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Center(
//                       child: Text(
//                         cat,
//                         style: TextStyle(
//                           color: isSelected ? Colors.white : Colors.black87,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//
//           SizedBox(height: 10),
//
//           // Notes Grid
//           Expanded(
//             child: filteredNotes.isEmpty
//                 ? Center(child: Text("No notes in this category"))
//                 : GridView.builder(
//                     padding: EdgeInsets.all(12),
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                       mainAxisSpacing: 12,
//                       crossAxisSpacing: 12,
//                       childAspectRatio: 3 / 2,
//                     ),
//                     itemCount: filteredNotes.length,
//                     itemBuilder: (context, index) {
//                       final note = filteredNotes[index];
//                       return Container(
//                         padding: EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.yellow[100],
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               note.title,
//                               style: TextStyle(fontWeight: FontWeight.bold),
//                             ),
//                             SizedBox(height: 6),
//                             Expanded(
//                               child: Text(
//                                 note.content,
//                                 overflow: TextOverflow.fade,
//                               ),
//                             ),
//                             Align(
//                               alignment: Alignment.bottomRight,
//                               child: Text(
//                                 "📅 ${note.date}",
//                                 style: TextStyle(fontSize: 12),
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class Note {
//   final String title;
//   final String content;
//   final String category;
//   final String date;
//
//   Note({
//     required this.title,
//     required this.content,
//     required this.category,
//     required this.date,
//   });
// }
//
