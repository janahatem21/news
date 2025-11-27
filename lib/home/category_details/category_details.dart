import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/home/category_details/widget/source_tab_widget.dart';
import 'package:news/model/SourceResponse.dart';
import 'package:news/model/category.dart';

class CategoryDetails extends StatefulWidget {
  final Category category;
  const CategoryDetails({super.key, required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  late Future<SourceResponse> _sourcesFuture;
  TextEditingController searchController = TextEditingController();
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    _sourcesFuture = ApiManager.getSources(categoryId: widget.category.id);
  }

  void _reloadSources() {
    setState(() {
      _sourcesFuture = ApiManager.getSources(categoryId: widget.category.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: searchController,
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
            style: TextStyle(
              color: Theme.of(context).textTheme.labelLarge?.color,
            ),
            decoration: InputDecoration(
              hintText: 'Search news...',
              hintStyle: TextStyle(
                color: Theme.of(context).textTheme.labelMedium?.color?.withOpacity(0.7),
              ),
              prefixIcon: Icon(Icons.search, color: Theme.of(context).iconTheme.color),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: Theme.of(context).splashColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: Theme.of(context).splashColor, width: 2),
              ),
            ),
          ),
        ),

        Expanded(
          child: FutureBuilder<SourceResponse>(
            future: _sourcesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.grey),
                );
              }
              if (snapshot.hasError) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Something went wrong"),
                    ElevatedButton(
                      onPressed: _reloadSources,
                      child: const Text('Try again'),
                    ),
                  ],
                );
              }
              if (snapshot.data?.status != 'ok') {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(snapshot.data!.message ?? "Unknown error"),
                    ElevatedButton(
                      onPressed: _reloadSources,
                      child: const Text('Try again'),
                    ),
                  ],
                );
              }

              var sources = snapshot.data!.sources ?? [];
              if (searchQuery.isNotEmpty) {
                sources = sources
                    .where((source) => source.name!
                    .toLowerCase()
                    .contains(searchQuery.toLowerCase()))
                    .toList();
              }

              if (sources.isEmpty) {
                return Center(
                  child: Text(
                    searchQuery.isEmpty ? "No sources available" : "No results found",
                    style: TextStyle(color: Theme.of(context).textTheme.labelLarge?.color),
                  ),
                );
              }

              return SourceTabWidget(sourceList: sources);
            },
          ),
        ),
      ],
    );
  }
}
