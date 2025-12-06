import 'package:flutter/material.dart';
import 'package:flutter_popup/flutter_popup.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';


import 'package:showcaseview/showcaseview.dart';

void main() => runApp(const MyApp());

Future<void> openLink(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    debugPrint("Could not launch $url");
  }
}

final List<Map<String, String>> tweetData = [
  {
    "userName": "Saga Murugan",
    "userHandle": "sagamurugan",
    "lastUpdate": "3h",
    "title": "Just tried the new Flutter widgets. Amazing!",
    "link": "https://flutter.dev",
    "previewImage": "https://picsum.photos/id/180/800/600",
    "previewTitle": "Build Beautiful Native Apps"
  },
  {
    "userName": "Sabarinathan",
    "userHandle": "sabari",
    "lastUpdate": "5h",
    "title": "Check out this awesome open-source project!",
    "link": "https://github.com/flutter/flutter",
    "previewImage": "https://picsum.photos/id/1/800/600",
    "previewTitle": "flutter/flutter · GitHub"
  },
  {
    "userName": "Sai Santhosh",
    "userHandle": "SaiSanthosh",
    "lastUpdate": "1h",
    "title": "New UI concept using Flutter.",
    "link": "https://dribbble.com",
    "previewImage": "https://picsum.photos/id/10/800/600",
    "previewTitle": "Dribbble — Discover design work"
  },
  {
    "userName": "Flutter Dev",
    "userHandle": "flutterdev",
    "lastUpdate": "45m",
    "title": "Hot reload is still the coolest ever!",
    "link": "https://medium.com/flutter",
    "previewImage": "https://picsum.photos/id/100/800/600",
    "previewTitle": "Flutter on Medium"
  },
  {
    "userName": "Tech News",
    "userHandle": "technews",
    "lastUpdate": "2d",
    "title": "Google releases new Dart update!",
    "link": "https://dart.dev",
    "previewImage": "https://picsum.photos/id/201/800/600",
    "previewTitle": "Dart Programming Language"
  },
  {
    "userName": "UI Master",
    "userHandle": "uimaster",
    "lastUpdate": "10m",
    "title": "Minimalist UI always looks clean.",
    "link": "https://uimovement.com",
    "previewImage": "https://picsum.photos/id/250/800/600",
    "previewTitle": "UI Movement — UI Inspiration"
  },
  {
    "userName": "Dev Updates",
    "userHandle": "devupdates",
    "lastUpdate": "8h",
    "title": "Top 10 Flutter packages you must know.",
    "link": "https://pub.dev",
    "previewImage": "https://picsum.photos/id/211/800/600",
    "previewTitle": "pub.dev — Dart Packages"
  },
  {
    "userName": "Code Field",
    "userHandle": "codefield",
    "lastUpdate": "30m",
    "title": "Learn Flutter animations step by step!",
    "link": "https://docs.flutter.dev/ui/animations",
    "previewImage": "https://picsum.photos/id/284/800/600",
    "previewTitle": "Animations in Flutter"
  },
  {
    "userName": "Open Source",
    "userHandle": "opensource",
    "lastUpdate": "7h",
    "title": "Contributing to open source improves skills.",
    "link": "https://github.com/explore",
    "previewImage": "https://picsum.photos/id/299/800/600",
    "previewTitle": "Explore GitHub"
  },
  {
    "userName": "Design Master",
    "userHandle": "designmaster",
    "lastUpdate": "12h",
    "title": "Typography matters more than you think.",
    "link": "https://fonts.google.com",
    "previewImage": "https://picsum.photos/id/340/800/600",
    "previewTitle": "Google Fonts — Typography Library"
  },
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ShowCaseWidget(
      builder: (context) {
        return MaterialApp(
          title: 'Twitter Clone',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF000000),
            textTheme: GoogleFonts.poppinsTextTheme().apply(
              bodyColor: Colors.white,
              displayColor: Colors.white,
            ),
            colorScheme: const ColorScheme.dark(
              background: Color(0xFF000000),
              surface: Color(0xFF121212),
              onSurface: Colors.white,
            ),
          ),
          home: const Scaffold(body: SafeArea(child: TweetFeed())),
        );
      },
    );
  }
}


class TweetFeed extends StatefulWidget {
  const TweetFeed({super.key});

  @override
  State<TweetFeed> createState() => _TweetFeedState();
}

class _TweetFeedState extends State<TweetFeed> {

  final profileKey = GlobalKey();
  final tweetKey = GlobalKey();
  final moreKey = GlobalKey();
  final shareKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ShowCaseWidget.of(context).startShowCase([
        profileKey, tweetKey, moreKey, shareKey
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 5),
      itemCount: tweetData.length,
      separatorBuilder: (_, __) =>
      const Divider(height: 1, color: Color(0xFF2C2C2C)),
      itemBuilder: (context, index) {
        final item = tweetData[index];
        return TweetCard(
          userName: item["userName"] ?? "",
          userHandle: item["userHandle"] ?? "",
          timeAgo: item["lastUpdate"] ?? "",
          tweetText: item["title"] ?? "",
          linkUrl: item["link"],
          previewImage: item["previewImage"],
          previewTitle: item["previewTitle"],


          showcaseProfile: index == 0 ? profileKey : null,
          showcaseTweet: index == 0 ? tweetKey : null,
          showcaseMore: index == 0 ? moreKey : null,
          showcaseShare: index == 0 ? shareKey : null,
        );
      },
    );
  }
}

class LinkPreviewBox extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String targetUrl;

  const LinkPreviewBox({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.targetUrl,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => openLink(targetUrl),
      child: Container(
        margin: const EdgeInsets.only(top: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF121212),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(8)),
              child: Image.network(
                imageUrl,
                height: 140,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.poppins(
                          fontSize: 14, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text(
                    targetUrl,
                    style: GoogleFonts.poppins(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class TweetCard extends StatelessWidget {
  final String userName;
  final String userHandle;
  final String timeAgo;
  final String tweetText;
  final String? linkUrl;
  final String? previewImage;
  final String? previewTitle;


  final GlobalKey? showcaseProfile;
  final GlobalKey? showcaseTweet;
  final GlobalKey? showcaseMore;
  final GlobalKey? showcaseShare;

  const TweetCard({
    super.key,
    required this.userName,
    required this.userHandle,
    required this.timeAgo,
    required this.tweetText,
    this.linkUrl,
    this.previewImage,
    this.previewTitle,

    required this.showcaseProfile,
    required this.showcaseTweet,
    required this.showcaseMore,
    required this.showcaseShare,
  });

  @override
  Widget build(BuildContext context) {
    final subTextColor = Colors.grey[500];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          showcaseProfile != null
              ? Showcase(
            key: showcaseProfile!,
            title: "User Profile",
            description: "This is the user's avatar.",
            child: const CircleAvatar(
              backgroundColor: Colors.blue,
              radius: 22,
              child: Icon(Icons.person, color: Colors.white),
            ),
          )
              : const CircleAvatar(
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
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: Colors.white),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "@$userHandle · $timeAgo",
                      style: GoogleFonts.poppins(
                          color: subTextColor, fontSize: 13),
                    ),
                    const Spacer(),


                    showcaseMore != null
                        ? Showcase(
                      key: showcaseMore!,
                      title: "Tweet Options",
                      description: "Pin or delete this tweet.",
                      child: _buildMoreButton(subTextColor),
                    )
                        : _buildMoreButton(subTextColor),
                  ],
                ),

                const SizedBox(height:6),

                showcaseTweet != null
                    ? Showcase(
                  key: showcaseTweet!,
                  title: "Tweet Text",
                  description: "This is the main tweet content.",
                  child: Text(
                    tweetText,
                    style: GoogleFonts.poppins(
                        color: Colors.white, fontSize: 15),
                  ),
                )
                    : Text(
                  tweetText,
                  style: GoogleFonts.poppins(
                      color: Colors.white, fontSize: 15),
                ),

                if (linkUrl != null &&
                    previewImage != null &&
                    previewTitle != null)
                  LinkPreviewBox(
                    imageUrl: previewImage!,
                    title: previewTitle!,
                    targetUrl: linkUrl!,
                  ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.mode_comment_outlined,
                        size: 18, color: subTextColor),
                    Icon(Icons.repeat, size: 18, color: subTextColor),
                    Icon(Icons.favorite_border,
                        size: 18, color: subTextColor),


                    showcaseShare != null
                        ? Showcase(
                      key: showcaseShare!,
                      title: "Share Tweet",
                      description: "Tap to share this tweet.",
                      child: _buildShareButton(),
                    )
                        : _buildShareButton(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildMoreButton(Color? subTextColor) {
    return CustomPopup(
      content: Container(
        width: 150,
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              dense: true,
              leading:
              const Icon(Icons.push_pin_outlined, color: Colors.white),
              title: Text('Pin Tweet',
                  style: GoogleFonts.poppins(color: Colors.white)),
              onTap: () {},
            ),
            ListTile(
              dense: true,
              leading: const Icon(Icons.delete_outline, color: Colors.red),
              title: Text('Delete',
                  style: GoogleFonts.poppins(color: Colors.white)),
              onTap: () {},
            ),
          ],
        ),
      ),
      child: Icon(Icons.more_vert, size: 18, color: subTextColor),
    );
  }

  Widget _buildShareButton() {
    return GestureDetector(
      onTap: () {
        final textToShare =
            '$tweetText${linkUrl != null ? "\n$linkUrl" : ""}';
        Share.share(textToShare);
      },
      child: const Icon(Icons.share_outlined,
          size: 18, color: Colors.blue),
    );
  }
}
