import 'package:conceptnest/services/question_services.dart';
import 'package:flutter/material.dart';
// import '../services/data_service.dart';

void showSearchDialog(BuildContext context) {
  List<Map<String, dynamic>> results = [];
  bool isLoading = false;

  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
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
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: const Text("Search Concepts"),
            content: SizedBox(
              width: double.maxFinite,
              child: Column(
                mainAxisSize: MainAxisSize.min,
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

                  const SizedBox(height: 10),

                  /// RESULTS
                  SizedBox(
                    height: 300,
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

                                  // TODO: Navigate to detail screen
                                  debugPrint(item.toString());
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Close"),
              ),
            ],
          );
        },
      );
    },
  );
}
