import 'package:flutter/material.dart';
import 'package:news/home/category_fragment/category_fragment.dart';
import 'package:news/home/drawer/home_drawer.dart';
import 'package:news/utils/app_colors.dart';
import 'category_details/category_details.dart';
import 'package:news/model/category.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Category? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedCategory == null ?
          'Home' : selectedCategory!.title,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        centerTitle: true,
      ),

      drawer: Drawer(
        backgroundColor: AppColors.blackColor,
        child: HomeDrawer(onDrawerItemClick: onDrawerItemClick,),
      ),

      body: selectedCategory == null
          ? CategoryFragment(onCategoryItemClick: onCategoryItemClick)
          : CategoryDetails(category: selectedCategory!,),
    );
  }

  void onCategoryItemClick(Category newSelectedCategory) {
      selectedCategory = newSelectedCategory;
      print('selectedCategory: ${selectedCategory?.id??''}');
      setState(() {
    });
  }

   void onDrawerItemClick(){
     selectedCategory = null;
     Navigator.pop(context);
     setState(() {

     });
   }
}
