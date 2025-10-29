class Person{
  String name;
  int age;
  String country;
  String image;

  Person({required this.name,
    required this.age,
    required this.country,
    required this.image});

  factory Person.named(Map<String,dynamic>json){
    return Person(name: json['name'],
        age: json['age'],
        country: json['country'],
        image: json['image']);
  }

}