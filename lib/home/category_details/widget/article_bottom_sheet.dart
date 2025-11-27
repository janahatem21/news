import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:news/home/category_details/full_article_page.dart';
import 'package:news/model/NewsResponse.dart';
import 'package:news/utils/app_colors.dart';
import 'package:news/utils/app_styels.dart';


void articleBottomSheet(BuildContext context, News news) {
  final isDark = Theme.of(context).scaffoldBackgroundColor == AppColors.blackColor;
  final screenHeight = MediaQuery.of(context).size.height;
  final screenWidth = MediaQuery.of(context).size.width;

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    isScrollControlled: true,
    backgroundColor: isDark ? AppColors.blackColor : AppColors.whiteColor,
    builder: (_) {
      return Padding(
        padding: EdgeInsets.all(screenWidth * 0.04),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (news.urlToImage != null && news.urlToImage!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: news.urlToImage!,
                  placeholder: (context, url) => Center(
                    child: CircularProgressIndicator(
                      color: isDark ? AppColors.whiteColor : AppColors.blackColor,
                    ),
                  ),
                  errorWidget: (context, url, error) =>
                      Icon(Icons.error, color: isDark ? AppColors.whiteColor : AppColors.blackColor),
                  height: screenHeight * 0.3,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            SizedBox(height: screenHeight * 0.02),
            Text(
              news.title ?? '',
              style: isDark ? AppStyles.bold16White : AppStyles.bold16Black,
            ),
            SizedBox(height: screenHeight * 0.01),
            Text(
              news.description ?? '',
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: isDark ? AppStyles.medium14White : AppStyles.medium14Black,
            ),
            SizedBox(height: screenHeight * 0.02),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? AppColors.whiteColor : AppColors.blackColor,
                  padding: EdgeInsets.symmetric(vertical: screenHeight * 0.015),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  if (news.url != null && news.url!.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ArticleWebView(url: news.url!),
                      ),
                    );
                  }
                },
                child: Text(
                  "View Full Article",
                  style: TextStyle(
                    fontSize: screenHeight * 0.02,
                    color: isDark ? AppColors.blackColor : AppColors.whiteColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
