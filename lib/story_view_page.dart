import 'package:flutter/material.dart';
import 'package:story_view/story_view.dart';

class StoryViewPage extends StatefulWidget {
  const StoryViewPage({super.key});

  @override
  State<StoryViewPage> createState() => _StoryViewPageState();
}

class _StoryViewPageState extends State<StoryViewPage> {
  final controller = StoryController();
  @override
  Widget build(BuildContext context) {
    return Material(
      child: StoryView(
        storyItems: [
          StoryItem.text(
              title: "Wel Come Sajjad Ali",
              backgroundColor: Colors.purple.shade200,
              duration: const Duration(seconds: 5)),
          StoryItem.pageImage(
            imageFit: BoxFit.cover,
            url:
                "https://cdn.pixabay.com/photo/2018/08/14/13/23/ocean-3605547__340.jpg",
            controller: controller,
            duration: const Duration(seconds: 5),
          ),
          StoryItem.pageImage(
              imageFit: BoxFit.cover,
              url:
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRo8Vw-IIvOt6Ao9ESYJbajVDzHGd_I4eLDnQ&usqp=CAU",
              controller: controller,
              duration: const Duration(seconds: 5)),
          StoryItem.pageImage(
              imageFit: BoxFit.cover,
              url:
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHwwFmBAbHK_qoIPveVJWSB18YcgwgoF-WCQ&usqp=CAU",
              controller: controller,
              duration: const Duration(seconds: 5)),
        ],
        controller: controller,
        repeat: false,
        inline: false,
        indicatorColor: Colors.white,
      ),
    );
  }
}
