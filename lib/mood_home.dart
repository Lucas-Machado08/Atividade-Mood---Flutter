import 'package:flutter/material.dart';
import 'dart:math' as math;

class MoodHome extends StatefulWidget {
  const MoodHome({super.key});

  @override
  State<MoodHome> createState() => _MoodHomeState();
}

class _MoodHomeState extends State<MoodHome> {

  String _currentMood = 'Nenhum';
  Color _containerColor = Colors.grey.shade300;
  double _containerSize = 150.0;
  IconData _moodIcon = Icons.help_outline;
  String _moodText = 'Como você está hoje?';
  double _borderRadius = 20.0;
  
  double _messageOpacity = 0.0;
  String _extraMessage = '';


  void _changeMood(String mood) {
    setState(() {
      _currentMood = mood;
      _messageOpacity = 1.0;

      if (mood == 'Feliz') {
        _containerColor = Colors.yellow.shade600;
        _containerSize = 200.0;
        _moodIcon = Icons.sentiment_very_satisfied;
        _moodText = 'Hoje estou feliz!';
        _borderRadius = 100.0; 
        _extraMessage = 'Que bom ver essa energia positiva!';
      } else if (mood == 'Calmo') {
        _containerColor = Colors.blue.shade300;
        _containerSize = 180.0;
        _moodIcon = Icons.cloud;
        _moodText = 'Momento de tranquilidade.';
        _borderRadius = 40.0; 
        _extraMessage = 'Respire fundo e aproveite a paz.';
      } else if (mood == 'Animado') {
        _containerColor = Colors.orange;
        _containerSize = 220.0;
        _moodIcon = Icons.bolt;
        _moodText = 'Energia total!';
        _borderRadius = 10.0; 
        _extraMessage = 'Vamos com tudo para o próximo desafio!';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood App'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
     
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Escolha um humor e veja a mágica acontecer!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              
           
              Wrap(
                spacing: 10,
                children: [
                  ElevatedButton(
                    onPressed: () => _changeMood('Feliz'),
                    child: const Text('Feliz'),
                  ),
                  ElevatedButton(
                    onPressed: () => _changeMood('Calmo'),
                    child: const Text('Calmo'),
                  ),
                  ElevatedButton(
                    onPressed: () => _changeMood('Animado'),
                    child: const Text('Animado'),
                  ),
                ],
              ),
              
              const SizedBox(height: 40),

     
              Stack(
                alignment: Alignment.center,
                children: [
                
                  _buildScene(),
                  
               
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOut,
                    width: _containerSize,
                    height: _containerSize,
                    decoration: BoxDecoration(
                      color: _containerColor,
                      borderRadius: BorderRadius.circular(_borderRadius),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(_moodIcon, size: _containerSize * 0.3, color: Colors.white),
                        const SizedBox(height: 10),
                        Text(
                          _moodText,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

         
              AnimatedOpacity(
                opacity: _messageOpacity,
                duration: const Duration(seconds: 1),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Você escolheu o humor $_currentMood.',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _extraMessage,
                        style: const TextStyle(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildScene() {
    return AnimatedOpacity(
      opacity: _currentMood != 'Nenhum' ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 800),
      child: SizedBox(
        width: 300,
        height: 300,
        child: Stack(
          children: [
            if (_currentMood == 'Feliz')
        
              Positioned(
                top: 0,
                right: 20,
                child: TweenAnimationBuilder(
                  tween: Tween<double>(begin: 0, end: 2 * math.pi),
                  duration: const Duration(seconds: 10),
                  builder: (context, double angle, child) {
                    return Transform.rotate(
                      angle: angle,
                      child: const Icon(Icons.wb_sunny, color: Colors.orangeAccent, size: 60),
                    );
                  },
                ),
              ),
            if (_currentMood == 'Calmo')
            
              TweenAnimationBuilder(
                tween: Tween<double>(begin: -50, end: 250),
                duration: const Duration(seconds: 8),
                builder: (context, double value, child) {
                  return Positioned(
                    top: 20,
                    left: value,
                    child: const Icon(Icons.cloud, color: Colors.lightBlueAccent, size: 50),
                  );
                },
              ),
            if (_currentMood == 'Animado')
            
              Positioned(
                bottom: 20,
                left: 30,
                child: TweenAnimationBuilder(
                  tween: Tween<double>(begin: 0.5, end: 1.5),
                  duration: const Duration(milliseconds: 500),
                  builder: (context, double scale, child) {
                    return Transform.scale(
                      scale: scale,
                      child: const Icon(Icons.flash_on, color: Colors.deepOrange, size: 50),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}