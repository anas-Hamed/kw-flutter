class Category{
  int id;
  String name;
  int? parentId;
  String? image;
  List<Category>? children;

  Category(this.id, this.name,this.image);

  Category.fromJson(json) :
        id = json['id'],
        name = json['name'],
        parentId = json['parent_id'],
        children = json['children'] != null ? json['children'].map((el) => Category.fromJson(el)).cast<Category>()
            .toList() : null,
        image = json['image'];

}