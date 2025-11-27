import 'package:flutter/material.dart';
import 'package:news/home/category_details/widget/source_name.dart';
import 'package:news/home/news/new_widget.dart';
import 'package:news/model/SourceResponse.dart';
import 'package:news/utils/app_colors.dart';

class SourceTabWidget extends StatefulWidget {
  final List<Sources> sourceList;

  const SourceTabWidget({super.key, required this.sourceList});

  @override
  State<SourceTabWidget> createState() => _SourceTabWidgetState();
}

class _SourceTabWidgetState extends State<SourceTabWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sourceList.length,
      child: Column(
        children: [
          TabBar(
            tabAlignment: TabAlignment.start,
            dividerColor: AppColors.transparentColor,
            indicatorColor: Theme.of(context).splashColor,
            isScrollable: true,
            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            tabs: widget.sourceList.map((source) {
              return SourceName(
                source: source,
                isSelected: selectedIndex ==
                    widget.sourceList.indexOf(source),
              );
            }).toList(),
          ),
          Expanded(
            child:
          NewWidget(source: widget.sourceList[selectedIndex])
          )
        ],
      ),
    );
  }
}
