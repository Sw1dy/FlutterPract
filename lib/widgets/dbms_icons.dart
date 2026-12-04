import 'package:flutter/material.dart';


const Map<String, IconData> _dbmsIcons = {
  'data_object': Icons.data_object,
  'storage': Icons.storage,
  'memory': Icons.memory,
};

IconData dbmsIcon(String name) => _dbmsIcons[name] ?? Icons.storage;