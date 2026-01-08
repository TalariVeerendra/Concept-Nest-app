// import 'package:flutter/material.dart';

// class SearchScreen extends StatelessWidget {
//   const SearchScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Column(
//         children: [
//           SizedBox(height: 10),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             decoration: BoxDecoration(
//               color: Colors.blue,
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: TextField(
//               style: const TextStyle(color: Colors.white, fontSize: 16),
//               textAlignVertical: TextAlignVertical.center,
//               decoration: InputDecoration(
//                 hintText: "Search........",
//                 hintStyle: TextStyle(color: Colors.white),

//                 prefixIcon: Icon(Icons.search, color: Colors.white),
//                 filled: true,
//                 fillColor: Colors.transparent,
//                 border: InputBorder.none,
//                 suffixIcon: Icon(Icons.mic, color: Colors.white),
//               ),
//             ),
//           ),
//           SizedBox(height: 20),
//           SizedBox(
//             height: 110,
//             child: ListView(
//               scrollDirection: Axis.horizontal,
//               children: [
//                 _buildRecentContact("UPSC", context),
//                 _buildRecentContact("Bank", context),
//                 _buildRecentContact("Navy", context),
//                 _buildRecentContact("Railway", context),
//                 _buildRecentContact("Army", context),
//                 _buildRecentContact("UPSC", context),
//                 _buildRecentContact("Bank", context),
//                 _buildRecentContact("Navy", context),
//                 _buildRecentContact("Railway", context),
//                 _buildRecentContact("Army", context),
//                 // _buildRecentContact("Valleys", context),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRecentContact(String name, BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 10),
//       child: Column(
//         children: [
//           CircleAvatar(
//             radius: 30,
//             backgroundImage: NetworkImage(
//               '',
//             ),
//           ),
//           SizedBox(height: 5),
//           Text(name, style: TextStyle(fontSize: 15, color: Colors.black)),
//         ],
//       ),
//     );
//   }
// }
import 'package:conceptnest/explanation/go_to_another.dart';
import 'package:conceptnest/services/question_services.dart';
import 'package:flutter/material.dart';
// import '../services/data_service.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: GestureDetector(
        onTap: () => _showSearchDialog(context),
        child: Container(
          // height: 20,
          // constraints: const BoxConstraints(minHeight: 20),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            children: [
              Icon(Icons.search, color: Colors.grey),
              SizedBox(width: 10),
              Text("Search concepts...", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔍 SEARCH ALERT DIALOG
  void _showSearchDialog(BuildContext context) {
    List<Map<String, dynamic>> results = [];
    bool isLoading = false;

    showDialog(
      context: context,
      builder: (context) {
        return SingleChildScrollView(
          child: StatefulBuilder(
            builder: (context, setState) {
              Future<void> search(String query) async {
                if (query.isEmpty) {
                  setState(() => results = []);
                  return;
                }

                setState(() => isLoading = true);

                final data = await DataService.searchAll(query);

                setState(() {
                  results = data;
                  isLoading = false;
                });
              }

              return AlertDialog(
                insetPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Search Concepts"),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                content: SizedBox(
                  width: double.maxFinite,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      /// SEARCH FIELD
                      TextField(
                        autofocus: true,
                        onChanged: search,
                        decoration: InputDecoration(
                          hintText: "Type to search...",
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.grey.shade200,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      /// RESULTS
                      SizedBox(
                        height: 500,
                        // width: double.infinity,
                        child: isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : results.isEmpty
                            ? const Center(child: Text("No results found"))
                            : ListView.builder(
                                itemCount: results.length,
                                itemBuilder: (context, index) {
                                  final item = results[index];
                                  return ListTile(
                                    leading: const Icon(Icons.book_outlined),
                                    title: Text(item['title'] ?? ''),
                                    subtitle: Text(item['source'] ?? ''),
                                    onTap: () {
                                      Navigator.pop(context);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              GoToAnother(data: item),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
