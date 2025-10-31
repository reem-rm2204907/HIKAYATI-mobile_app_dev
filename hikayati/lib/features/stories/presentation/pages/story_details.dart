import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hikayati/features/stories/domain/entities/story.dart';

class StoryDetails extends StatelessWidget {
  final Story story;
  
  const StoryDetails({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Story detail"),),
      body:  Center(child: Text("Story Details Screen")));
  }
}
