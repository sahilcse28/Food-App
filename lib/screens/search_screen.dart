import 'package:flutter/material.dart';

    class SearchScreen extends StatefulWidget {
    final Map<String, List<Map<String, String>>> categoryItems;

    const SearchScreen({super.key, required this.categoryItems});

    @override
    State<SearchScreen> createState() => _SearchPageState();
    }

        class _SearchPageState extends State<SearchScreen> {
        String searchQuery = "";
        final TextEditingController _searchController = TextEditingController();

        @override
        Widget build(BuildContext context) {
        // Flatten all category items into a single list
        List<Map<String, String>> allItems = widget.categoryItems.values.expand((list) => list).toList();

        // Apply search filter
        List<Map<String, String>> filteredItems = allItems
            .where((item) =>
        (item["name"] ?? "")
            .toLowerCase()
            .contains(searchQuery.toLowerCase()))
            .toList();

        return Scaffold(
        appBar: AppBar(
        title: TextField(
        controller: _searchController,
        autofocus: true,
        decoration: const InputDecoration(
        hintText: "Search food...",
        border: InputBorder.none,
        ),
        onChanged: (value) {
        setState(() {
        searchQuery = value;
        });
        },
        ),
        actions: [
        IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
        _searchController.clear();
        setState(() {
        searchQuery = "";
        });
        },
        )
        ],
        ),
        body: filteredItems.isEmpty
        ? const Center(child: Text("No items found"))
            : ListView.builder(
        itemCount: filteredItems.length,
        itemBuilder: (context, index) {
        final item = filteredItems[index];
        return Card(
        shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: ListTile(
        leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
        item["image"] ?? "",
        height: 50,
        width: 50,
        fit: BoxFit.cover,
        ),
        ),
        title: Text(item["name"] ?? ""),
        subtitle: Text("₹${item["price"] ?? "100"}"),
        ),
        );
        },
        ),
        );
        }
        }
