class ImageItem{
  int id;
  String path;

  ImageItem.fromJson(json): id = json['id'],path = json['path'];
}