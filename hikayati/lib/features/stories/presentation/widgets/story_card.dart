import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hikayati/core/navigation/app_router.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

class StoryCard extends StatelessWidget {
  final String imageUrl;
  final Story story;
  const StoryCard({super.key, required this.imageUrl, required this.story});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.49,
      height: 265,
      child: Card(
        margin: EdgeInsets.all(8.0),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 2.0,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text(story.title)),
                  PopupMenuButton(
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        child: Text("View Details"),
                        onTap: () => context.push('/storyDetailsPage',extra: story),
                      ),
                    ],
                  ),
                ],
              ),
              Image.network(
                imageUrl,
                loadingBuilder: (context, child, loadingProgress) =>
                    loadingProgress == null
                    ? child
                    : CircularProgressIndicator(),
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.error_outline),
                fit: BoxFit.contain,
                width: 130,
                height: 130,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: Icon(Icons.favorite_outline),
                    onPressed: () {
                      _likeStory();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Story Liked"),
                          backgroundColor: Colors.blue,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.download),
                    onPressed: () {
                      _downloadStory();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Story Downloaded"),
                          backgroundColor: Colors.blue,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


  void _likeStory() {}
  void _downloadStory() {}
}
