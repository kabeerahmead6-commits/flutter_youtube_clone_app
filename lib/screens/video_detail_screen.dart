import 'package:flutter/material.dart';
import 'package:flutter_youtube_clone_app/common/colors.dart';
import 'package:flutter_youtube_clone_app/json/home_video.dart';
import 'package:video_player/video_player.dart';

/*
Title:VideoDetailScreen
Purpose:VideoDetailScreen
Created By:Kalpesh Khandla
*/

class VideoDetailScreen extends StatefulWidget {
  String? thumbnail;
  String? title;
  String? viewCount;
  String? dayAgo;
  String? username;
  String? profile;
  String? subscribeCount;
  String? likeCount;
  String? unlikeCount;
  String? videoUrl;

  VideoDetailScreen({
    super.key,
    this.thumbnail,
    this.title,
    this.viewCount,
    this.dayAgo,
    this.username,
    this.profile,
    this.subscribeCount,
    this.likeCount,
    this.unlikeCount,
    this.videoUrl,
  });

  @override
  _VideoDetailPageState createState() => _VideoDetailPageState();
}

class _VideoDetailPageState extends State<VideoDetailScreen> {
  bool isSwitched = true;

  // for video player
  VideoPlayerController? _controller;
  Future<void>? _initializeVideoPlayerFuture;
  int _playBackTime = 0;

  // The values that are passed when changing quality
  Duration newCurrentPosition = Duration.zero;

  @override
  void initState() {
    super.initState();
    final String? url = widget.videoUrl;
    if (url != null && url.isNotEmpty) {
      final controller = VideoPlayerController.asset(url);
      _controller = controller;
      _initializeVideoPlayerFuture = controller.initialize().then((_) {
        if (!mounted) return;
        setState(() {
          controller.play();
        });
      });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1b1c1e),
      body: getBody(),
    );
  }

  Widget getBody() {
    final size = MediaQuery.of(context).size;
    final bool isVideoReady =
        _controller != null && _controller!.value.isInitialized;
    final String thumbnailPath = widget.thumbnail ?? '';
    final String profileUrl = widget.profile ?? '';

    return SafeArea(
      child: Column(
        children: <Widget>[
          isVideoReady
              ? Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: _controller!.value.aspectRatio,
                      child: VideoPlayer(_controller!),
                    ),
                    AspectRatio(
                      aspectRatio: _controller!.value.aspectRatio,
                      child: Center(
                        child: IconButton(
                          icon: Icon(
                            _controller!.value.isPlaying
                                ? null
                                : Icons.play_arrow,
                            size: 60,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            setState(() {
                              _controller!.value.isPlaying
                                  ? _controller!.pause()
                                  : _controller!.play();
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                )
              : Container(
                  width: size.width,
                  height: 250,
                  decoration: BoxDecoration(
                    image: thumbnailPath.isNotEmpty
                        ? DecorationImage(
                            image: AssetImage(thumbnailPath),
                            fit: BoxFit.contain,
                          )
                        : null,
                  ),
                ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: <Widget>[
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 10),
                    child: Column(
                      children: <Widget>[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            SizedBox(
                              width: size.width - 80,
                              child: Text(
                                widget.title ?? '',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: white.withOpacity(0.8),
                                  fontWeight: FontWeight.w500,
                                  height: 1.3,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Icon(
                                  Icons.arrow_drop_down_sharp,
                                  color: white.withOpacity(0.7),
                                  size: 18,
                                ),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: <Widget>[
                            Text(
                              "${widget.viewCount ?? ''} views - ${widget.dayAgo ?? ''}",
                              style: TextStyle(
                                color: white.withOpacity(0.4),
                                fontSize: 13,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Column(
                                children: <Widget>[
                                  Icon(
                                    Icons.thumb_up_alt_outlined,
                                    color: white.withOpacity(0.5),
                                    size: 26,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    (widget.likeCount ?? '0').toString(),
                                    style: TextStyle(
                                      color: white.withOpacity(0.4),
                                      fontSize: 13,
                                    ),
                                  )
                                ],
                              ),
                              Column(
                                children: <Widget>[
                                  Icon(
                                    Icons.thumb_down_outlined,
                                    color: white.withOpacity(0.5),
                                    size: 26,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    (widget.unlikeCount ?? '0').toString(),
                                    style: TextStyle(
                                      color: white.withOpacity(0.4),
                                      fontSize: 13,
                                    ),
                                  )
                                ],
                              ),
                              Column(
                                children: <Widget>[
                                  Icon(
                                    Icons.share,
                                    color: white.withOpacity(0.5),
                                    size: 26,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Share",
                                    style: TextStyle(
                                      color: white.withOpacity(0.4),
                                      fontSize: 13,
                                    ),
                                  )
                                ],
                              ),
                              Column(
                                children: <Widget>[
                                  Icon(
                                    Icons.download_done_sharp,
                                    color: white.withOpacity(0.5),
                                    size: 26,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Download",
                                    style: TextStyle(
                                      color: white.withOpacity(0.4),
                                      fontSize: 13,
                                    ),
                                  )
                                ],
                              ),
                              Column(
                                children: <Widget>[
                                  Icon(
                                    Icons.plus_one,
                                    color: white.withOpacity(0.5),
                                    size: 26,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Save",
                                    style: TextStyle(
                                      color: white.withOpacity(0.4),
                                      fontSize: 13,
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                  Divider(color: white.withOpacity(0.1)),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.white12,
                                image: profileUrl.isNotEmpty
                                    ? DecorationImage(
                                        image: NetworkImage(profileUrl),
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 10),
                            SizedBox(
                              width: (MediaQuery.of(context).size.width - 180),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    widget.username ?? '',
                                    style: TextStyle(
                                      color: white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      height: 1.3,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Row(
                                    children: <Widget>[
                                      Text(
                                        "${widget.subscribeCount ?? '0'} Subscribers",
                                        style: TextStyle(
                                          color: white.withOpacity(0.4),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                        Text(
                          "SUBSCRIBE",
                          style: TextStyle(
                            color: red,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Divider(color: white.withOpacity(0.1)),
                  Padding(
                    padding: const EdgeInsets.only(right: 0, left: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          "Up next",
                          style: TextStyle(
                            fontSize: 14,
                            color: white.withOpacity(0.4),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Row(
                          children: <Widget>[
                            Text(
                              "Autoplay",
                              style: TextStyle(
                                fontSize: 14,
                                color: white.withOpacity(0.4),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Switch(
                              value: isSwitched,
                              onChanged: (value) {
                                setState(() {
                                  isSwitched = value;
                                });
                              },
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Column(
                      children: List.generate(home_video_detail.length, (index) {
                        final item = home_video_detail[index];
                        return GestureDetector(
                          onTap: () {
                            _startPlay(item);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: Row(
                              children: <Widget>[
                                Container(
                                  width:
                                      (MediaQuery.of(context).size.width - 50) /
                                          2,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    image: DecorationImage(
                                      image: AssetImage(item['thumnail_img']),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  child: Stack(
                                    children: <Widget>[
                                      Positioned(
                                        bottom: 10,
                                        right: 12,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.black.withOpacity(0.8),
                                            borderRadius:
                                                BorderRadius.circular(3),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(3.0),
                                            child: Text(
                                              item['video_duration'],
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: white.withOpacity(0.4),
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: <Widget>[
                                      SizedBox(
                                        width: (MediaQuery.of(context)
                                                    .size
                                                    .width -
                                                130) /
                                            2,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Text(
                                              item['title'],
                                              style: TextStyle(
                                                color: white.withOpacity(0.9),
                                                fontWeight: FontWeight.w500,
                                                height: 1.3,
                                                fontSize: 14,
                                              ),
                                              maxLines: 3,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Text(
                                              item['username'],
                                              style: TextStyle(
                                                color: white.withOpacity(0.4),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Row(
                                              children: <Widget>[
                                                Text(
                                                  item['view_count'],
                                                  style: TextStyle(
                                                    color: white.withOpacity(0.4),
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                      Icon(
                                        Icons.more_vert,
                                        color: white.withOpacity(0.4),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Future<bool> _clearPrevious() async {
    await _controller?.pause();
    return true;
  }

  Future<void> _startPlay(dynamic videoItem) async {
    setState(() {
      _initializeVideoPlayerFuture = null;
    });
    Future.delayed(const Duration(milliseconds: 200), () {
      _clearPrevious().then((_) {
        _initializePlay(videoItem['video_url']);
      });
    });

    setState(() {
      widget.title = videoItem['title'];
      widget.viewCount = videoItem['view_count'];
      widget.dayAgo = videoItem['day_ago'];
      widget.username = videoItem['username'];
      widget.profile = videoItem['profile_img'];
      widget.subscribeCount = videoItem['subscriber_count'];
      widget.likeCount = videoItem['like_count'];
      widget.unlikeCount = videoItem['unlike_count'];
      widget.videoUrl = videoItem['video_url'];
    });
  }

  Future<void> _initializePlay(String? videoPath) async {
    if (videoPath == null || videoPath.isEmpty) return;
    await _controller?.dispose();
    final controller = VideoPlayerController.asset(videoPath);
    controller.addListener(() {
      if (!mounted) return;
      setState(() {
        _playBackTime = controller.value.position.inSeconds;
      });
    });
    _controller = controller;
    _initializeVideoPlayerFuture = controller.initialize().then((_) {
      if (!mounted) return;
      controller.seekTo(newCurrentPosition);
      controller.play();
      setState(() {});
    });
  }
}
