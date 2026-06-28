class Habit {

  String id;

  String title;

  String description;

  String category;

  bool completed;

  int streak;

  String lastCompleted;

  String createdDate;


  Habit({

    required this.id,

    required this.title,

    this.description="",

    this.category="General",

    this.completed=false,

    this.streak=0,

    this.lastCompleted="",

    this.createdDate="",

  });



  Map<String,dynamic> toJson(){

    return {

      "id":id,

      "title":title,

      "description":description,

      "category":category,

      "completed":completed,

      "streak":streak,

      "lastCompleted":lastCompleted,

      "createdDate":createdDate,

    };

  }





  factory Habit.fromJson(Map<String,dynamic> json){


    return Habit(

      id:json["id"],

      title:json["title"],

      description:json["description"] ?? "",

      category:json["category"] ?? "General",

      completed:json["completed"] ?? false,

      streak:json["streak"] ?? 0,

      lastCompleted:json["lastCompleted"] ?? "",

      createdDate:json["createdDate"] ?? "",

    );


  }


}