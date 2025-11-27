import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/home/drawer/widget/app_config_item.dart';
import 'package:news/home/drawer/widget/divider_item.dart';
import 'package:news/home/drawer/widget/drawer_item.dart';
import 'package:news/utils/app_colors.dart';
import 'package:news/utils/app_styels.dart';
import 'package:news/utils/assets_manager.dart';

class HomeDrawer extends StatelessWidget{
  final VoidCallback onDrawerItemClick;
  const HomeDrawer ({super.key, required this.onDrawerItemClick});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: height * 0.20,
          alignment: Alignment.center,
          color: AppColors.whiteColor,
          child: Text('News App',
          style: AppStyles.bold24Black,),
        ),
        InkWell(
          onTap: (){
            onDrawerItemClick();
          },
        child:
        DrawerItem(iconName: AssetsManager.homeIcon,
            text: 'Go To Home')),
        DividerItem(),

        DrawerItem(iconName: AssetsManager.themeIcon,
            text: 'Theme'),
        AppConfigItem(name: 'Dark',),
        SizedBox(height: height*0.02,),
        DividerItem(),

        DrawerItem(iconName: AssetsManager.languageIcon,
            text: 'Language'),
        AppConfigItem(name: 'English',),
        SizedBox(height: height*0.02,),


      ],
    );
  }




}