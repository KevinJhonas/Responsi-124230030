// class Spaceflight {
//   final int count;
//   final String next;
//   final dynamic previous;
//   final List<Result> results;

//   Spaceflight({
//     required this.count,
//     required this.next,
//     required this.previous,
//     required this.results,
//   });

//   factory Spaceflight.fromJson(Map<String, dynamic> json) {
//     return Spaceflight(
//       count: json['count'],
//       next: json['next'],
//       previous: json['previous'],
//       results: List<Result>.from(json['result'].map((x) => Result.fromjson(x))),
//     );
//   }
// }

class Article {
  final int id;
  final String title;
  final String imageurl;
  final String summary;
  final String url;
  final String publishedAt;
  final String newsSite;

  Article({
    required this.id,
    required this.title,
    required this.imageurl,
    required this.summary,
    required this.url,
    required this.publishedAt,
    required this.newsSite,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] ?? "",
      title: json['title'] ?? "",
      imageurl: json['image_url'] ?? "",
      summary: json['summary'] ?? "",
      url: json['url'] ?? "",
      publishedAt: json['published_at'] ?? "",
      newsSite: json['news_site'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'image_url': imageurl,
      'summary': summary,
      'url': url,
      'publishedAt': publishedAt,
      'newsSite': newsSite,
    };
  }
}

// class MealDetail {
//   final String idMeal;
//   final String strMeal;
//   final String strCategory;
//   final String strArea;
//   final String strInstructions;
//   final String strMealThumb;
//   final String strYoutube;

//   MealDetail({
//     required this.idMeal,
//     required this.strMeal,
//     required this.strCategory,
//     required this.strArea,
//     required this.strInstructions,
//     required this.strMealThumb,
//     required this.strYoutube,
//   });

//   factory MealDetail.fromJson(Map<String, dynamic> json) {
//     return MealDetail(
//       idMeal: json['idMeal'],
//       strMeal: json['strMeal'],
//       strCategory: json['strCategory'],
//       strArea: json['strArea'],
//       strInstructions: json['strInstructions'],
//       strMealThumb: json['strMealThumb'],
//       strYoutube: json['strYoutube'] ?? "",
//     );
//   }
// }
