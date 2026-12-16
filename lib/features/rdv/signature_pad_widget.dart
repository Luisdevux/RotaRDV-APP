// lib/features/rdv/signature_pad_widget.dart

import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/theme/app_theme.dart';

class SignaturePadController extends ChangeNotifier {
  final List<List<Offset>> _strokes = [];
  List<Offset>? _activeStroke;
  Size? _canvasSize;

  List<List<Offset>> get strokes => _strokes;
  bool get isEmpty => _strokes.isEmpty;
  Size? get canvasSize => _canvasSize;

  void updateCanvasSize(Size size) {
    if (size.width > 0 && size.height > 0) {
      _canvasSize = size;
    }
  }

  void startStroke(Offset point) {
    _activeStroke = [point];
    _strokes.add(_activeStroke!);
    notifyListeners();
  }

  void appendPoint(Offset point) {
    _activeStroke?.add(point);
    notifyListeners();
  }

  void endStroke() {
    _activeStroke = null;
  }

  void undo() {
    if (_strokes.isNotEmpty) {
      _strokes.removeLast();
      notifyListeners();
    }
  }

  void clear() {
    _strokes.clear();
    _activeStroke = null;
    notifyListeners();
  }

  Future<Uint8List?> exportPngBytes({int width = 640, int height = 240, Size? canvasSize}) async {
    if (_strokes.isEmpty) return null;

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(
      recorder,
      Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
    );

    // Fundo branco opaco para legibilidade em PDFs e auditoria
    canvas.drawRect(
      Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
      Paint()..color = const Color(0xFFFFFFFF),
    );

    final effectiveSize = canvasSize ?? _canvasSize;
    final double sx = (effectiveSize != null && effectiveSize.width > 0) ? width / effectiveSize.width : 1.0;
    final double sy = (effectiveSize != null && effectiveSize.height > 0) ? height / effectiveSize.height : 1.0;

    final paint = Paint()
      ..color = const Color(0xFF0F172A)
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (final stroke in _strokes) {
      if (stroke.isEmpty) continue;
      if (stroke.length == 1) {
        final p = Offset(stroke.first.dx * sx, stroke.first.dy * sy);
        canvas.drawCircle(p, 1.8, paint..style = PaintingStyle.fill);
        paint.style = PaintingStyle.stroke;
        continue;
      }
      final path = Path()..moveTo(stroke.first.dx * sx, stroke.first.dy * sy);
      for (int i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].dx * sx, stroke[i].dy * sy);
      }
      canvas.drawPath(path, paint);
    }

    final picture = recorder.endRecording();
    final image = await picture.toImage(width, height);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData?.buffer.asUint8List();
  }
}

class SignaturePadWidget extends StatefulWidget {
  final SignaturePadController controller;
  final double height;

  const SignaturePadWidget({
    super.key,
    required this.controller,
    this.height = 180,
  });

  @override
  State<SignaturePadWidget> createState() => _SignaturePadWidgetState();
}

class _SignaturePadWidgetState extends State<SignaturePadWidget> {
  final GlobalKey _paintKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          key: _paintKey,
          height: widget.height,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: AppRadius.mdRadius,
            border: Border.all(color: colors.border, width: 1.5),
          ),
          child: ClipRRect(
            borderRadius: AppRadius.mdRadius,
            child: Stack(
              children: [
                if (widget.controller.isEmpty)
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(LucideIcons.penTool, size: 22, color: Colors.grey.shade400),
                        const SizedBox(height: 4),
                        Text(
                          'Assine aqui com o dedo',
                          style: GoogleFonts.lexend(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 28,
                  child: Container(height: 1, color: Colors.grey.shade300),
                ),
                LayoutBuilder(
                  builder: (context, constraints) {
                    widget.controller.updateCanvasSize(
                      Size(constraints.maxWidth, constraints.maxHeight),
                    );
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onPanStart: (details) => widget.controller.startStroke(details.localPosition),
                      onPanUpdate: (details) => widget.controller.appendPoint(details.localPosition),
                      onPanEnd: (_) => widget.controller.endStroke(),
                      child: CustomPaint(
                        size: Size.infinite,
                        painter: _SignaturePainter(widget.controller.strokes),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton.icon(
              onPressed: widget.controller.isEmpty ? null : widget.controller.undo,
              icon: const Icon(LucideIcons.undo2, size: 14),
              label: Text('Desfazer', style: GoogleFonts.lexend(fontSize: 12)),
            ),
            TextButton.icon(
              onPressed: widget.controller.isEmpty ? null : widget.controller.clear,
              icon: const Icon(LucideIcons.eraser, size: 14),
              label: Text('Limpar', style: GoogleFonts.lexend(fontSize: 12)),
            ),
          ],
        ),
      ],
    );
  }
}

class _SignaturePainter extends CustomPainter {
  final List<List<Offset>> strokes;

  _SignaturePainter(this.strokes);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0F172A)
      ..strokeWidth = 2.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (final stroke in strokes) {
      if (stroke.isEmpty) continue;
      if (stroke.length == 1) {
        canvas.drawCircle(stroke.first, 1.6, paint..style = PaintingStyle.fill);
        paint.style = PaintingStyle.stroke;
        continue;
      }
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (int i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].dx, stroke[i].dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SignaturePainter oldDelegate) => true;
}
