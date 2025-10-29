import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:local_json_used/Person.dart';

class localService{
  Future<String> _loaddata() async{
    return await rootBundle.loadString('assets/data/info.json');
  }
  Future<List<Person>> featcData() async{
    String jasonString = await _loaddata();
    final List<dynamic>jsonresponse=json.decode(jasonString);
    return jsonresponse.map((json)=>Person.named(json)).toList();
  }
}