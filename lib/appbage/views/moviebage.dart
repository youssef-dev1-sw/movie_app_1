import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Moviebage extends ConsumerStatefulWidget {
  const Moviebage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MoviebageState();
}

class _MoviebageState extends ConsumerState<Moviebage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('your movies here')),
      body: Container(),
    );
  }
}
