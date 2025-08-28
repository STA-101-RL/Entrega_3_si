import 'package:flutter/material.dart';

class CustomButton extends StatefulWidget {
  final String text;    
  final Color color;       
  final VoidCallback onTap; 

  const CustomButton({
    super.key,
    required this.text,
    this.color = const Color.fromARGB(255, 10, 33, 210),
    required this.onTap,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isGlowing = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() {
          _isGlowing = true;
        });
      },
      onTapUp: (_) {
        Future.delayed(const Duration(milliseconds: 300), () {
          setState(() {
            _isGlowing = false;
          });
          widget.onTap(); 
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: _isGlowing
              ? [
                  BoxShadow(
                    color: const Color.fromARGB(255, 191, 172, 0),
                    blurRadius: 20,
                    spreadRadius: 5,
                  )
                ]
              : [],
        ),
        child: Text(
          widget.text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
