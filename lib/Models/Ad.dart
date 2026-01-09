
class Ad {
  int id;
  int? relatedId;
  String?
  image,
      relatedType,
      link;

  Ad.fromJson(json) :
        id = json['id'],
        relatedId = json['related_id'],
        image = json['image'],
        relatedType = json['related_type'],
        link = json['link'];



}