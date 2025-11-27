import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/home/news/news_item.dart';
import 'package:news/model/NewsResponse.dart';
import 'package:news/model/SourceResponse.dart';
import 'package:news/utils/app_colors.dart';

class NewWidget extends StatefulWidget {
  final Sources source;
  const NewWidget({super.key, required this.source});

  @override
  State<NewWidget> createState() => _NewWidgetState();
}

class _NewWidgetState extends State<NewWidget> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return FutureBuilder<NewsResponse>(
      future: ApiManager.getNewsBySourceId(widget.source.id ?? ''),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.greyColor,
            ),
          );
        }
        else if (snapshot.hasError) {
          return Column(
            children: [
              Text(
                'Something went wrong',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              ElevatedButton(
                onPressed: () {
                  ApiManager.getNewsBySourceId(widget.source?.id ??'');
                  setState(() {

                  });
                },
                child: Text(
                  'Try Again',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              )
            ],
          );
        }

        if (snapshot.data!.status != 'ok') {
          return Column(
            children: [
              Text(
                snapshot.data!.message ?? '',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              ElevatedButton(
                onPressed: () {
                  ApiManager.getNewsBySourceId(widget.source?.id ??'');
                  setState(() {

                  });
                },
                child: Text(
                  'Try Again',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              )
            ],
          );
        }

        var newsList = snapshot.data?.articles ?? [];

        return ListView.separated(
          padding: EdgeInsets.only(
            top: height*0.02
          ),
          itemBuilder: (context, index) {
            return NewsItem(news: newsList[index]);
          },
          separatorBuilder: (context, index) =>
          SizedBox(height: height*0.02,),
          itemCount: newsList.length,
        );
      },
    );
  }
}

