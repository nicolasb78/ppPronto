import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:nutrimente/entidades/user.dart';


final userBoxProvider = Provider<Box<User>>((ref) {
  return Hive.box<User>('users'); 
});