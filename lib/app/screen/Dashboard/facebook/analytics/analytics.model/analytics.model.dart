// // analytics_model.dart
// // =====================================================
// // ✅ ALL MODELS IN ONE FILE (CLEAN & SAFE)
// // =====================================================

// // ================= ROOT MODEL =================

// class AnalyticsModel {
//   final List<Metric> metrics;
//   final List<FbPost> posts;
//   final List<PageData> pages;
//   final List<MessageTag> messageTags;
//   final List<StoryTag> storyTags;
//   final List<PostMetric> postMetrics;

//   AnalyticsModel({
//     required this.metrics,
//     required this.posts,
//     required this.pages,
//     required this.messageTags,
//     required this.storyTags,
//     required this.postMetrics,
//   });

//   factory AnalyticsModel.fromJson(Map<String, dynamic> json) {
//     return AnalyticsModel(
//       metrics: (json['metrics'] as List? ?? [])
//           .map((e) => Metric.fromJson(e))
//           .toList(),

//       posts: (json['posts'] as List? ?? [])
//           .map((e) => FbPost.fromJson(e))
//           .toList(),

//       pages: (json['pages'] as List? ?? [])
//           .map((e) => PageData.fromJson(e))
//           .toList(),

//       messageTags: (json['messageTags'] as List? ?? [])
//           .map((e) => MessageTag.fromJson(e))
//           .toList(),

//       storyTags: (json['storyTags'] as List? ?? [])
//           .map((e) => StoryTag.fromJson(e))
//           .toList(),

//       postMetrics: (json['postMetricsJson'] as List? ?? [])
//           .map((e) => PostMetric.fromJson(e))
//           .toList(),
//     );
//   }
// }

// class FbPost {
//   final int? id;
//   final String? postId;
//   final String? pageId;
//   final String? pageName;
//   final String? message;

//   final int likes;
//   final int comments;
//   final int shares;

//   final int love;
//   final int haha;
//   final int wow;
//   final int sad;
//   final int angry;
//   final int care;

//   final String? mediaUrl;
//   final String? permalinkUrl;
//   final String? postCreatedTime;

//   FbPost({
//     this.id,
//     this.postId,
//     this.pageId,
//     this.pageName,
//     this.message,
//     required this.likes,
//     required this.comments,
//     required this.shares,
//     required this.love,
//     required this.haha,
//     required this.wow,
//     required this.sad,
//     required this.angry,
//     required this.care,
//     this.mediaUrl,
//     this.permalinkUrl,
//     this.postCreatedTime,
//   });

//   factory FbPost.fromJson(Map<String, dynamic> json) {
//     return FbPost(
//       id: json['id'],
//       postId: json['postId'],
//       pageId: json['pageId'],
//       pageName: json['pageName'],
//       message: json['message'],

//       likes: json['likesCount'] ?? 0,
//       comments: json['commentsCount'] ?? 0,
//       shares: json['sharesCount'] ?? 0,

//       love: json['loveCount'] ?? 0,
//       haha: json['hahaCount'] ?? 0,
//       wow: json['wowCount'] ?? 0,
//       sad: json['sadCount'] ?? 0,
//       angry: json['angryCount'] ?? 0,
//       care: json['careCount'] ?? 0,

//       mediaUrl: json['mediaUrl'],
//       permalinkUrl: json['permalinkUrl'],
//       postCreatedTime: json['postCreatedTime'],
//     );
//   }
// }

// // ================= METRICS =================

// class Metric {
//   final String? metricName;
//   final String? pageId;
//   final String? pageName;
//   final String? postId;
//   final String? postName;
//   final List<Point> points;

//   Metric({
//     this.metricName,
//     this.pageId,
//     this.pageName,
//     this.postId,
//     this.postName,
//     required this.points,
//   });

//   factory Metric.fromJson(Map<String, dynamic> json) {
//     return Metric(
//       metricName: json['metricName'],
//       pageId: json['pageId'],
//       pageName: json['pageName'],
//       postId: json['postId'],
//       postName: json['postName'],
//       points: (json['points'] as List? ?? [])
//           .map((e) => Point.fromJson(e))
//           .toList(),
//     );
//   }
// }

// class Point {
//   final String dateLabel;
//   final int value;

//   Point({
//     required this.dateLabel,
//     required this.value,
//   });

//   factory Point.fromJson(Map<String, dynamic> json) {
//     return Point(
//       dateLabel: json['dateLabel'],
//       value: json['value'] ?? 0,
//     );
//   }
// }

// // ================= PAGE & CAMPAIGN =================

// class PageData {
//   final String? pageId;
//   final String? pageName;
//   final String? pageImageUrl;
//   final int fans;
//   final int reach;
//   final int views;
//   final List<Campaign> campaigns;

//   PageData({
//     this.pageId,
//     this.pageName,
//     this.pageImageUrl,
//     required this.fans,
//     required this.reach,
//     required this.views,
//     required this.campaigns,
//   });

//   factory PageData.fromJson(Map<String, dynamic> json) {
//     return PageData(
//       pageId: json['pageId'],
//       pageName: json['pageName'],
//       pageImageUrl: json['pageImageUrl'],
//       fans: json['pageFans'] ?? 0,
//       reach: json['reachCount'] ?? 0,
//       views: json['pageViewTotal'] ?? 0,
//       campaigns: (json['campaigns'] as List? ?? [])
//           .map((e) => Campaign.fromJson(e))
//           .toList(),
//     );
//   }
// }

// class Campaign {
//   final String? campaignId;
//   final String? campaignName;
//   final List<CampaignPost> posts;

//   Campaign({
//     this.campaignId,
//     this.campaignName,
//     required this.posts,
//   });

//   factory Campaign.fromJson(Map<String, dynamic> json) {
//     return Campaign(
//       campaignId: json['campaignId'],
//       campaignName: json['campaignName'],
//       posts: (json['posts'] as List? ?? [])
//           .map((e) => CampaignPost.fromJson(e))
//           .toList(),
//     );
//   }
// }

// class CampaignPost {
//   final String? postId;
//   final String? instagramUserId;

//   CampaignPost({this.postId, this.instagramUserId});

//   factory CampaignPost.fromJson(Map<String, dynamic> json) {
//     return CampaignPost(
//       postId: json['postId'],
//       instagramUserId: json['instagramUserId'],
//     );
//   }
// }

// // ================= TAG MODELS =================

// class MessageTag {
//   final String? pageId;
//   final String? postId;
//   final String? tagId;
//   final String? name;

//   MessageTag({
//     this.pageId,
//     this.postId,
//     this.tagId,
//     this.name,
//   });

//   factory MessageTag.fromJson(Map<String, dynamic> json) {
//     return MessageTag(
//       pageId: json['pageId'],
//       postId: json['postId'],
//       tagId: json['tagId'],
//       name: json['name'],
//     );
//   }
// }

// class StoryTag {
//   final String? pageId;
//   final String? postId;
//   final String? tagId;
//   final String? name;

//   StoryTag({
//     this.pageId,
//     this.postId,
//     this.tagId,
//     this.name,
//   });

//   factory StoryTag.fromJson(Map<String, dynamic> json) {
//     return StoryTag(
//       pageId: json['pageId'],
//       postId: json['postId'],
//       tagId: json['tagId'],
//       name: json['name'],
//     );
//   }
// }

// // ================= POST METRICS =================

// class PostMetric {
//   final String? pageId;
//   final String? postId;
//   final String? metricName;
//   final List<Point> points;

//   PostMetric({
//     this.pageId,
//     this.postId,
//     this.metricName,
//     required this.points,
//   });

//   factory PostMetric.fromJson(Map<String, dynamic> json) {
//     return PostMetric(
//       pageId: json['pageId'],
//       postId: json['postId'],
//       metricName: json['metricName'],
//       points: (json['points'] as List? ?? [])
//           .map((e) => Point.fromJson(e))
//           .toList(),
//     );
//   }
// }
