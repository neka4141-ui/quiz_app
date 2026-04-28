import 'package:flutter/material.dart';

class ShimmerLoading extends StatefulWidget {
  final Widget child;
  final bool isLoading;

  const ShimmerLoading({
    super.key,
    required this.child,
    required this.isLoading,
  });

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading> {
  Listenable? _replay;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_replay != null) {
      _replay!.removeListener(_replayShimmer);
    }
    _replay = _getContainerRenderBox()?.paintBounds;
    _replay?.addListener(_replayShimmer);
  }

  RenderBox? _getContainerRenderBox() {
    final renderObject = context.findRenderObject();
    if (renderObject is RenderBox) {
      return renderObject;
    }
    return null;
  }

  void _replayShimmer() {
    setState(() {});
  }

  @override
  void dispose() {
    _replay?.removeListener(_replayShimmer);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isLoading) {
      return widget.child;
    }

    return Stack(
      children: [
        widget.child,
        Positioned.fill(
          child: ClipRect(
            child: FractionallySizedBox(
              widthFactor: 0.5,
              child: _Shimmer(
                duration: const Duration(milliseconds: 1500),
                gradient: const LinearGradient(
                  colors: [
                    Color(0x00FFFFFF),
                    Color(0x33FFFFFF),
                    Color(0x00FFFFFF),
                  ],
                  stops: [0.0, 0.5, 1.0],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Shimmer extends StatefulWidget {
  final Duration duration;
  final Gradient gradient;

  const _Shimmer({
    required this.duration,
    required this.gradient,
  });

  @override
  State<_Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<_Shimmer> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return FractionalTranslation(
          translation: Offset(_controller.value * 2 - 1, 0),
          child: child,
        );
      },
      child: DecoratedBox(
        decoration: BoxDecoration(gradient: widget.gradient),
      ),
    );
  }
}
