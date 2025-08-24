import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:myapp/Models/post_Model.dart';
import 'package:http/http.dart' as http;

const apikey = "55b11219d81d6d70eb83a4a126d11f9b";

final UpComingApi =
    "https://api.themoviedb.org/3/movie/upcoming?api_key=$apikey";

final popularApi = "https://api.themoviedb.org/3/movie/popular?api_key=$apikey";

final nowShowingApi =
      "https://api.themoviedb.org/3/movie/now_playing?api_key=$apikey";

class ApiServices {
  
  Future<List<Movie>> getNowShowing() async {
    final response = await http.get(Uri.parse(nowShowingApi));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body)['results'];
      List<Movie> movies = data.map((x) => Movie.fromMap(x)).toList();
      return movies;
    } else {
      throw Exception("Failed to load data");
    }
  }

    Future<List<Movie>> getUpComing() async {
    final response = await http.get(Uri.parse(UpComingApi));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body)['results'];
      List<Movie> movies = data.map((x) => Movie.fromMap(x)).toList();
      return movies;
    } else {
      throw Exception("Failed to load data");
    }
  }

      Future<List<Movie>> getPopular() async {
    final response = await http.get(Uri.parse(popularApi));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body)['results'];
      List<Movie> movies = data.map((x) => Movie.fromMap(x)).toList();
      return movies;
    } else {
      throw Exception("Failed to load data");
    }
  }

}
