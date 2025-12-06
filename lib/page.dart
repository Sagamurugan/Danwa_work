import 'package:flutter/material.dart';
import 'package:flutter_link_previewer/flutter_link_previewer.dart';
import 'package:flutter_popup/flutter_popup.dart';
import 'package:share_plus/share_plus.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Twitter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF000000),
        colorScheme: const ColorScheme.dark(
          background: Color(0xFF000000),
          surface: Color(0xFF121212),
          primary: Colors.blue,
          onSurface: Colors.white,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white, fontSize: 15),
        ),
      ),
      home: const Scaffold(
        body: SafeArea(child: TweetFeed()),
      ),
    );
  }
}

class TweetFeed extends StatelessWidget {
  const TweetFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 5),
      children: const [
        TweetCard(
          userName: "Saga Murugan",
          userHandle: "sagamurugan",
          timeAgo: "3h",
          tweetText:
          "Just tried the new Flutter widgets. Amazing!",
          linkUrl: "https://flutter.dev",
        ),
        Divider(height: 1, color: Color(0xFF2C2C2C)),
        TweetCard(
          userName: "Sabarinathan",
          userHandle: "sabari",
          timeAgo: "5h",
          tweetText:
          "Check out this awesome open-source project!",
          linkUrl: "https://github.com/flutter/flutter",
        ),
      ],
    );
  }
}

class TweetCard extends StatelessWidget {
  final String userName;
  final String userHandle;
  final String timeAgo;
  final String tweetText;
  final String? linkUrl;

  const TweetCard({
    super.key,
    required this.userName,
    required this.userHandle,
    required this.timeAgo,
    required this.tweetText,
    this.linkUrl,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Colors.white.withOpacity(0.9);
    final subTextColor = Colors.grey[500];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const CircleAvatar(
            backgroundColor: Colors.blue,
            radius: 22,
            child: Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 10),


          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        userName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: textColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "@$userHandle · $timeAgo",
                      style: TextStyle(
                        color: subTextColor,
                        fontSize: 13,
                      ),
                    ),
                    const Spacer(),
                    CustomPopup(
                      content: Container(
                        width: 130,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A1A),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              dense: true,
                              leading: const Icon(
                                Icons.push_pin_outlined,
                                color: Colors.white,
                              ),
                              title: const Text(
                                'Pin Tweet',
                                style: TextStyle(color: Colors.white),
                              ),
                              onTap: () => Navigator.pop(context),
                            ),
                            ListTile(
                              dense: true,
                              leading: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                              title: const Text(
                                'Delete',
                                style: TextStyle(color: Colors.white),
                              ),
                              onTap: () => Navigator.pop(context),
                            ),
                          ],
                        ),
                      ),
                      child: Icon(Icons.more_vert, size: 18, color: subTextColor),
                    ),
                  ],
                ),

                const SizedBox(height: 5),


                Text(
                  tweetText,
                  style: TextStyle(fontSize: 15, height: 1.4, color: textColor),
                ),

                const SizedBox(height: 6),


                if (linkUrl != null && linkUrl!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 6, bottom: 8),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1A1A),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: LinkPreview(
                        text: linkUrl!,
                        onLinkPreviewDataFetched: (data) {},
                        enableAnimation: true,
                      ),
                    ),
                  ),


                Padding(
                  padding: const EdgeInsets.only(top: 4, right: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _actionButton(Icons.mode_comment_outlined, "12"),
                      _actionButton(Icons.repeat, "5"),
                      _actionButton(Icons.favorite_border, "47"),
                      GestureDetector(
                        onTap: () => Share.share(
                          'Check out this post by @$userHandle: ${linkUrl ?? ''}',
                        ),
                        child: _actionButton(Icons.share_outlined, ""),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[400]),
        if (label.isNotEmpty) ...[
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(color: Colors.grey[400], fontSize: 13),
          ),
        ],
      ],
    );
  }
}

