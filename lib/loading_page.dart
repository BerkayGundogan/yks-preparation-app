import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingPage extends StatefulWidget {
  final Widget nextPage;

  const LoadingPage({super.key, required this.nextPage});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  final List<String> lottieAnimations = [
    'https://lottie.host/feef78cf-0f99-4c9f-8d21-c3b66e198dec/vgT2OJDo4M.json',
    'https://lottie.host/c94bb973-abd9-49ab-9392-350540bd22e7/bVo4CUojsi.json',
    'https://lottie.host/af443cff-5752-4d60-8116-b6d1f253c845/srft52hGj4.json', 
    'https://lottie.host/2726c727-0205-4233-858f-b32dd97868c8/vZr1LCe18B.json', 
    'https://lottie.host/341bf08a-00d0-4cf3-98df-3303be1aecc9/rnfuXLyNNf.json', 
    'https://lottie.host/10672595-a65f-47eb-a6ee-284b2ead8952/XwqqRxIKF2.json',
  ];

  late String selectedAnimation;

  @override
  void initState() {
    super.initState();
    selectedAnimation = (lottieAnimations..shuffle()).first;

    Future.delayed(Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => widget.nextPage),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Lottie.network(
          selectedAnimation,
          width: 200,
          height: 200,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
