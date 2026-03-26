import 'package:flutter/material.dart';
import 'contentfeed_widgets/contentfeed_filter/contentfeed_filter.dart';
import 'contentfeed_widgets/contentfeed_card/contentfeed_card.dart' hide ContentfeedFilter;

class ContentFeed extends StatefulWidget {
  @override
  State<ContentFeed> createState() => _ContentFeedState();
}

class _ContentFeedState extends State<ContentFeed> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
         ContentfeedFilter(),
        const SizedBox(height: 10),

        SizedBox(
          height: 900, 
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 4,
            itemBuilder: (context, index) {
              return Container(
                width: 320,
                margin: const EdgeInsets.only(right: 16),
                child:  ContentFeedCard(),
              );
            },
          ),
        ),
      ],
    );
  }
}

