import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:news/utils/app_colors.dart';

class ArticleWebView extends StatefulWidget {
  final String url;

  const ArticleWebView({super.key, required this.url});

  @override
  State<ArticleWebView> createState() => _ArticleWebViewState();
}

class _ArticleWebViewState extends State<ArticleWebView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).scaffoldBackgroundColor == AppColors.blackColor;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.blackColor : AppColors.whiteColor,
        iconTheme: IconThemeData(color: isDark ? AppColors.whiteColor : AppColors.blackColor),
        title: Text(
          "Full Article",
          style: TextStyle(color: isDark ? AppColors.whiteColor : AppColors.blackColor),
        ),
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
