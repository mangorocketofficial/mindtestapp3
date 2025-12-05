import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AnswerButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isSelected;
  final List<Color>? gradientColors;

  const AnswerButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isSelected = false,
    this.gradientColors,
  });

  @override
  State<AnswerButton> createState() => _AnswerButtonState();
}

class _AnswerButtonState extends State<AnswerButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppConstants.shortAnimationDuration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    _controller.forward().then((_) {
      _controller.reverse();
      widget.onPressed();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTap: _handleTap,
        child: AnimatedContainer(
          duration: AppConstants.mediumAnimationDuration,
          margin: const EdgeInsets.symmetric(
            vertical: AppConstants.paddingSmall,
          ),
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          decoration: BoxDecoration(
            gradient: widget.isSelected && widget.gradientColors != null
                ? LinearGradient(
                    colors: widget.gradientColors!,
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  )
                : null,
            color: widget.isSelected && widget.gradientColors == null
                ? Theme.of(context).primaryColor
                : Colors.white,
            borderRadius: BorderRadius.circular(
              AppConstants.borderRadiusMedium,
            ),
            border: Border.all(
              color: widget.isSelected
                  ? Colors.transparent
                  : Colors.grey.shade300,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.isSelected
                    ? (widget.gradientColors?[0] ?? Colors.blue)
                        .withOpacity(0.3)
                    : Colors.black.withOpacity(0.05),
                blurRadius: widget.isSelected ? 15 : 5,
                offset: Offset(0, widget.isSelected ? 5 : 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // Selection indicator
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.isSelected
                      ? Colors.white
                      : Colors.transparent,
                  border: Border.all(
                    color: widget.isSelected
                        ? Colors.white
                        : Colors.grey.shade400,
                    width: 2,
                  ),
                ),
                child: widget.isSelected
                    ? Icon(
                        Icons.check,
                        size: 16,
                        color: widget.gradientColors?[0] ?? Colors.blue,
                      )
                    : null,
              ),
              const SizedBox(width: AppConstants.paddingMedium),

              // Answer text
              Expanded(
                child: Text(
                  widget.text,
                  style: AppConstants.bodyMedium.copyWith(
                    color: widget.isSelected
                        ? Colors.white
                        : Colors.grey.shade800,
                    fontWeight: widget.isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
