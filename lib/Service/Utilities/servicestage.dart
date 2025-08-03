import 'dart:convert';

import 'package:coronapp/Model/mydatamodel.dart';
import 'package:http/http.dart' as http;

import 'appurl.dart';
class ServiceState{

static  Future<mycoronadatamodel>fetchworlddata () async{
    final response = await http.get(Uri.parse(AppUrl.worldStatesApi));
var data = jsonDecode(response.body);
    if(response.statusCode == 200){
return mycoronadatamodel.fromJson(data);
    }else{
throw Exception("Error");
    }

  }
  static  Future<List<dynamic>>coutrieslistdata () async{
    final response = await http.get(Uri.parse(AppUrl.countriesList));
var data = jsonDecode(response.body);
    if(response.statusCode == 200){
return data;
    }else{
throw Exception("Error");
    }

  }
}