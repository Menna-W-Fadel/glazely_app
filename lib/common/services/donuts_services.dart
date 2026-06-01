import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:glazely/common/model/donut_model.dart';

Future<List<Donut>> loadDonuts() async {
  final String response =
      await rootBundle.loadString('assets/data/donuts.json');

  final List data = json.decode(response);

  return data.map((e) => Donut.fromJson(e)).toList();
}