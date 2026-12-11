import 'dart:math' as math;
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../assets/assets.dart';
import '../theme/theme.dart';

/// Available official Tsl7tk logo asset variants.
enum Tsl7tkLogoVariant {
  lockup,
  lockupWhite,
  lockupMono,
  lockupArabic,
  mark,
  markWhite,
  markMono,
}

/// Renders an official Tsl7tk SVG logo asset with crisp vector scaling and
/// locked aspect ratio so the brand mark is never stretched or distorted.
class Tsl7tkLogo extends StatefulWidget {
  const Tsl7tkLogo({
    super.key,
    this.variant = Tsl7tkLogoVariant.lockup,
    this.width,
    this.height,
    this.semanticLabel,
  });

  /// Full lockup (mark + Tsl7tk name + tagline) for light surfaces.
  const Tsl7tkLogo.lockup({
    super.key,
    this.width = 220,
    this.height,
    this.semanticLabel,
  }) : variant = Tsl7tkLogoVariant.lockup;

  /// Reversed all-white lockup for navy or dark surfaces.
  const Tsl7tkLogo.lockupWhite({
    super.key,
    this.width = 220,
    this.height,
    this.semanticLabel,
  }) : variant = Tsl7tkLogoVariant.lockupWhite;

  /// Single-color navy lockup for monochrome documents or invoices.
  const Tsl7tkLogo.lockupMono({
    super.key,
    this.width = 220,
    this.height,
    this.semanticLabel,
  }) : variant = Tsl7tkLogoVariant.lockupMono;

  /// Arabic name lockup with the same mark and tagline.
  const Tsl7tkLogo.lockupArabic({
    super.key,
    this.width = 220,
    this.height,
    this.semanticLabel,
  }) : variant = Tsl7tkLogoVariant.lockupArabic;

  /// Square car-and-wrench mark for compact placements (< 200 px wide).
  const Tsl7tkLogo.mark({
    super.key,
    this.width = 64,
    this.height,
    this.semanticLabel,
  }) : variant = Tsl7tkLogoVariant.mark;

  /// Reversed all-white square mark for navy or dark surfaces.
  const Tsl7tkLogo.markWhite({
    super.key,
    this.width = 64,
    this.height,
    this.semanticLabel,
  }) : variant = Tsl7tkLogoVariant.markWhite;

  /// Single-color navy square mark.
  const Tsl7tkLogo.markMono({
    super.key,
    this.width = 64,
    this.height,
    this.semanticLabel,
  }) : variant = Tsl7tkLogoVariant.markMono;

  final Tsl7tkLogoVariant variant;
  final double? width;
  final double? height;
  final String? semanticLabel;

  /// Maps a [Tsl7tkLogoVariant] to its bundled asset path.
  static String assetPathFor(Tsl7tkLogoVariant variant) {
    switch (variant) {
      case Tsl7tkLogoVariant.lockup:
        return Tsl7tkAssets.logoLockup;
      case Tsl7tkLogoVariant.lockupWhite:
        return Tsl7tkAssets.logoLockupWhite;
      case Tsl7tkLogoVariant.lockupMono:
        return Tsl7tkAssets.logoLockupMono;
      case Tsl7tkLogoVariant.lockupArabic:
        return Tsl7tkAssets.logoLockupArabic;
      case Tsl7tkLogoVariant.mark:
        return Tsl7tkAssets.logoMark;
      case Tsl7tkLogoVariant.markWhite:
        return Tsl7tkAssets.logoMarkWhite;
      case Tsl7tkLogoVariant.markMono:
        return Tsl7tkAssets.logoMarkMono;
    }
  }

  static double _defaultAspectRatio(Tsl7tkLogoVariant variant) {
    switch (variant) {
      case Tsl7tkLogoVariant.lockup:
      case Tsl7tkLogoVariant.lockupWhite:
      case Tsl7tkLogoVariant.lockupMono:
      case Tsl7tkLogoVariant.lockupArabic:
        return 330.0 / 217.0;
      case Tsl7tkLogoVariant.mark:
      case Tsl7tkLogoVariant.markWhite:
      case Tsl7tkLogoVariant.markMono:
        return 1.0;
    }
  }

  static double _defaultWidth(Tsl7tkLogoVariant variant) {
    switch (variant) {
      case Tsl7tkLogoVariant.lockup:
      case Tsl7tkLogoVariant.lockupWhite:
      case Tsl7tkLogoVariant.lockupMono:
      case Tsl7tkLogoVariant.lockupArabic:
        return 220.0;
      case Tsl7tkLogoVariant.mark:
      case Tsl7tkLogoVariant.markWhite:
      case Tsl7tkLogoVariant.markMono:
        return 64.0;
    }
  }

  @override
  State<Tsl7tkLogo> createState() => _Tsl7tkLogoState();
}

class _Tsl7tkLogoState extends State<Tsl7tkLogo> {
  static final Map<String, Tsl7tkSvgVector> _vectorCache =
      <String, Tsl7tkSvgVector>{};

  Tsl7tkSvgVector? _vector;
  AssetBundle? _loadedBundle;
  String? _loadedPath;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadVectorIfNeeded();
  }

  @override
  void didUpdateWidget(covariant Tsl7tkLogo oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.variant != widget.variant) {
      _loadVectorIfNeeded();
    }
  }

  Future<void> _loadVectorIfNeeded() async {
    final String assetPath = Tsl7tkLogo.assetPathFor(widget.variant);
    final AssetBundle bundle = DefaultAssetBundle.of(context);
    if (_loadedPath == assetPath &&
        identical(_loadedBundle, bundle) &&
        _vector != null) {
      return;
    }

    _loadedPath = assetPath;
    _loadedBundle = bundle;

    final Tsl7tkSvgVector? cached = _vectorCache[assetPath];
    if (cached != null) {
      if (_vector != cached) {
        setState(() => _vector = cached);
      }
      return;
    }

    try {
      final String svgSource = await bundle.loadString(assetPath);
      final Tsl7tkSvgVector parsed = parseTsl7tkSvg(svgSource);
      _vectorCache[assetPath] = parsed;
      if (!mounted || _loadedPath != assetPath) {
        return;
      }
      setState(() => _vector = parsed);
    } catch (_) {
      if (!mounted || _loadedPath != assetPath) {
        return;
      }
      setState(() => _vector = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double aspectRatio =
        _vector != null && _vector!.viewBox.height > 0
            ? _vector!.viewBox.width / _vector!.viewBox.height
            : Tsl7tkLogo._defaultAspectRatio(widget.variant);

    final double resolvedWidth;
    final double resolvedHeight;
    if (widget.width != null && widget.height != null) {
      resolvedWidth = widget.width!;
      resolvedHeight = widget.height!;
    } else if (widget.width != null) {
      resolvedWidth = widget.width!;
      resolvedHeight = resolvedWidth / aspectRatio;
    } else if (widget.height != null) {
      resolvedHeight = widget.height!;
      resolvedWidth = resolvedHeight * aspectRatio;
    } else {
      resolvedWidth = Tsl7tkLogo._defaultWidth(widget.variant);
      resolvedHeight = resolvedWidth / aspectRatio;
    }

    final double paintWidth = resolvedHeight * aspectRatio;
    final double paintHeight = resolvedHeight;

    return Semantics(
      image: true,
      label: widget.semanticLabel ?? 'Tsl7tk logo',
      child: SizedBox(
        width: resolvedWidth,
        height: resolvedHeight,
        child: _vector == null
            ? const SizedBox.shrink()
            : FittedBox(
                fit: BoxFit.contain,
                child: CustomPaint(
                  size: Size(paintWidth, paintHeight),
                  painter: _Tsl7tkSvgPainter(_vector!),
                ),
              ),
      ),
    );
  }
}

/// Parsed vector representation of a Tsl7tk brand SVG file.
class Tsl7tkSvgVector {
  const Tsl7tkSvgVector({
    required this.viewBox,
    required this.layers,
  });

  final Rect viewBox;
  final List<Tsl7tkSvgPathLayer> layers;
}

/// Single filled vector path layer inside [Tsl7tkSvgVector].
class Tsl7tkSvgPathLayer {
  const Tsl7tkSvgPathLayer({
    required this.path,
    required this.color,
  });

  final Path path;
  final Color color;
}

/// Parses an outlined-path SVG string from `assets/logo/` into vector layers.
Tsl7tkSvgVector parseTsl7tkSvg(String svgSource) {
  final RegExp tagRegex = RegExp(r'<(/?)([a-zA-Z0-9:_-]+)([^>]*?)(/?)>');
  final RegExp attrRegex = RegExp(r'''([a-zA-Z0-9:_-]+)\s*=\s*"([^"]*)"''');

  Rect viewBox = const Rect.fromLTWH(0, 0, 100, 100);
  final List<_Affine2D> transformStack = <_Affine2D>[_Affine2D.identity];
  final List<Tsl7tkSvgPathLayer> layers = <Tsl7tkSvgPathLayer>[];

  for (final RegExpMatch match in tagRegex.allMatches(svgSource)) {
    final bool isClosing = match.group(1) == '/';
    final String tagName = match.group(2)!.toLowerCase();
    final String attrSource = match.group(3) ?? '';
    final bool isSelfClosing = match.group(4) == '/';

    if (tagName == 'g') {
      if (isClosing) {
        if (transformStack.length > 1) {
          transformStack.removeLast();
        }
        continue;
      }
      if (!isSelfClosing) {
        final Map<String, String> attrs = _extractAttributes(
          attrRegex,
          attrSource,
        );
        final _Affine2D local = _parseTransform(attrs['transform']);
        transformStack.add(transformStack.last.multiplied(local));
      }
      continue;
    }

    if (tagName == 'svg' && !isClosing) {
      final Map<String, String> attrs = _extractAttributes(
        attrRegex,
        attrSource,
      );
      viewBox = _parseViewBox(attrs);
      continue;
    }

    if (tagName == 'path' && !isClosing) {
      final Map<String, String> attrs = _extractAttributes(
        attrRegex,
        attrSource,
      );
      final String? d = attrs['d'];
      if (d == null || d.trim().isEmpty) {
        continue;
      }
      final Color fillColor = _parseSvgColor(attrs['fill']);
      if (fillColor.a == 0) {
        continue;
      }
      final Path rawPath = _parseSvgPathData(d);
      if (attrs['fill-rule']?.toLowerCase() == 'evenodd') {
        rawPath.fillType = PathFillType.evenOdd;
      }
      final Path transformedPath = rawPath.transform(
        transformStack.last.toMatrix4(),
      );
      layers.add(Tsl7tkSvgPathLayer(path: transformedPath, color: fillColor));
    }
  }

  return Tsl7tkSvgVector(viewBox: viewBox, layers: layers);
}

Map<String, String> _extractAttributes(RegExp attrRegex, String source) {
  final Map<String, String> attrs = <String, String>{};
  for (final RegExpMatch m in attrRegex.allMatches(source)) {
    attrs[m.group(1)!.toLowerCase()] = m.group(2)!;
  }
  return attrs;
}

Rect _parseViewBox(Map<String, String> attrs) {
  final String? vb = attrs['viewbox'];
  if (vb != null) {
    final List<double> nums = RegExp(
      r'[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?',
    ).allMatches(vb).map((RegExpMatch m) => double.parse(m.group(0)!)).toList();
    if (nums.length == 4 && nums[2] > 0 && nums[3] > 0) {
      return Rect.fromLTWH(nums[0], nums[1], nums[2], nums[3]);
    }
  }

  final double width = double.tryParse(attrs['width'] ?? '') ?? 100.0;
  final double height = double.tryParse(attrs['height'] ?? '') ?? 100.0;
  return Rect.fromLTWH(0, 0, width, height);
}

Color _parseSvgColor(String? fill) {
  if (fill == null || fill.trim().isEmpty) {
    return Tsl7tkColors.navy;
  }
  final String trimmed = fill.trim();
  if (trimmed.toLowerCase() == 'none' || trimmed.toLowerCase() == 'transparent') {
    return Colors.transparent;
  }
  if (trimmed.startsWith('#')) {
    final String hex = trimmed.substring(1);
    if (hex.length == 6) {
      final int? value = int.tryParse('FF$hex', radix: 16);
      if (value != null) {
        return Color(value);
      }
    } else if (hex.length == 3) {
      final String expanded = hex.split('').map((String c) => '$c$c').join();
      final int? value = int.tryParse('FF$expanded', radix: 16);
      if (value != null) {
        return Color(value);
      }
    }
  }
  return Tsl7tkColors.navy;
}

_Affine2D _parseTransform(String? transform) {
  if (transform == null || transform.trim().isEmpty) {
    return _Affine2D.identity;
  }

  _Affine2D result = _Affine2D.identity;
  final RegExp fnRegex = RegExp(r'([a-zA-Z]+)\s*\(([^)]*)\)');
  final RegExp numRegex = RegExp(r'[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?');

  for (final RegExpMatch match in fnRegex.allMatches(transform)) {
    final String op = match.group(1)!.toLowerCase();
    final List<double> args = numRegex
        .allMatches(match.group(2)!)
        .map((RegExpMatch m) => double.parse(m.group(0)!))
        .toList();

    if (op == 'translate' && args.isNotEmpty) {
      final double tx = args[0];
      final double ty = args.length > 1 ? args[1] : 0.0;
      result = result.multiplied(_Affine2D.translate(tx, ty));
    } else if (op == 'scale' && args.isNotEmpty) {
      final double sx = args[0];
      final double sy = args.length > 1 ? args[1] : sx;
      result = result.multiplied(_Affine2D.scale(sx, sy));
    }
  }

  return result;
}

Path _parseSvgPathData(String d) {
  final Path path = Path();
  final List<String> tokens = RegExp(
    r'[A-Za-z]|[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?',
  ).allMatches(d).map((RegExpMatch m) => m.group(0)!).toList();

  int index = 0;
  String command = '';
  double currX = 0.0;
  double currY = 0.0;
  double startX = 0.0;
  double startY = 0.0;

  bool hasNumber() => index < tokens.length && !_isCommand(tokens[index]);
  double nextNumber() => double.parse(tokens[index++]);

  while (index < tokens.length) {
    if (_isCommand(tokens[index])) {
      command = tokens[index++];
      if (command == 'Z' || command == 'z') {
        path.close();
        currX = startX;
        currY = startY;
        continue;
      }
    }

    switch (command) {
      case 'M':
      case 'm':
        if (!hasNumber()) {
          break;
        }
        final bool isRelative = command == 'm';
        final double x = nextNumber() + (isRelative ? currX : 0.0);
        final double y = nextNumber() + (isRelative ? currY : 0.0);
        path.moveTo(x, y);
        currX = x;
        currY = y;
        startX = x;
        startY = y;
        command = isRelative ? 'l' : 'L';
      case 'L':
      case 'l':
        while (hasNumber()) {
          final bool isRelative = command == 'l';
          final double x = nextNumber() + (isRelative ? currX : 0.0);
          final double y = nextNumber() + (isRelative ? currY : 0.0);
          path.lineTo(x, y);
          currX = x;
          currY = y;
        }
      case 'H':
      case 'h':
        while (hasNumber()) {
          final bool isRelative = command == 'h';
          final double x = nextNumber() + (isRelative ? currX : 0.0);
          path.lineTo(x, currY);
          currX = x;
        }
      case 'V':
      case 'v':
        while (hasNumber()) {
          final bool isRelative = command == 'v';
          final double y = nextNumber() + (isRelative ? currY : 0.0);
          path.lineTo(currX, y);
          currY = y;
        }
      case 'C':
      case 'c':
        while (hasNumber()) {
          final bool isRelative = command == 'c';
          final double baseX = isRelative ? currX : 0.0;
          final double baseY = isRelative ? currY : 0.0;
          final double x1 = nextNumber() + baseX;
          final double y1 = nextNumber() + baseY;
          final double x2 = nextNumber() + baseX;
          final double y2 = nextNumber() + baseY;
          final double x = nextNumber() + baseX;
          final double y = nextNumber() + baseY;
          path.cubicTo(x1, y1, x2, y2, x, y);
          currX = x;
          currY = y;
        }
      case 'Q':
      case 'q':
        while (hasNumber()) {
          final bool isRelative = command == 'q';
          final double baseX = isRelative ? currX : 0.0;
          final double baseY = isRelative ? currY : 0.0;
          final double x1 = nextNumber() + baseX;
          final double y1 = nextNumber() + baseY;
          final double x = nextNumber() + baseX;
          final double y = nextNumber() + baseY;
          path.quadraticBezierTo(x1, y1, x, y);
          currX = x;
          currY = y;
        }
      default:
        index++;
    }
  }

  return path;
}

bool _isCommand(String token) {
  if (token.length != 1) {
    return false;
  }
  final int code = token.codeUnitAt(0);
  return (code >= 65 && code <= 90) || (code >= 97 && code <= 122);
}

class _Affine2D {
  const _Affine2D(this.a, this.b, this.c, this.d, this.tx, this.ty);

  static const _Affine2D identity = _Affine2D(1, 0, 0, 1, 0, 0);

  factory _Affine2D.translate(double tx, double ty) =>
      _Affine2D(1, 0, 0, 1, tx, ty);

  factory _Affine2D.scale(double sx, double sy) =>
      _Affine2D(sx, 0, 0, sy, 0, 0);

  final double a;
  final double b;
  final double c;
  final double d;
  final double tx;
  final double ty;

  _Affine2D multiplied(_Affine2D other) {
    return _Affine2D(
      a * other.a + c * other.b,
      b * other.a + d * other.b,
      a * other.c + c * other.d,
      b * other.c + d * other.d,
      a * other.tx + c * other.ty + tx,
      b * other.tx + d * other.ty + ty,
    );
  }

  Float64List toMatrix4() {
    return Float64List.fromList(<double>[
      a, b, 0, 0,
      c, d, 0, 0,
      0, 0, 1, 0,
      tx, ty, 0, 1,
    ]);
  }
}

class _Tsl7tkSvgPainter extends CustomPainter {
  const _Tsl7tkSvgPainter(this.vector);

  final Tsl7tkSvgVector vector;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect vb = vector.viewBox;
    if (vb.width <= 0 || vb.height <= 0 || size.isEmpty) {
      return;
    }

    final double scale = math.min(
      size.width / vb.width,
      size.height / vb.height,
    );
    final double dx = (size.width - vb.width * scale) / 2.0;
    final double dy = (size.height - vb.height * scale) / 2.0;

    canvas.save();
    canvas.translate(dx, dy);
    canvas.scale(scale, scale);
    canvas.translate(-vb.left, -vb.top);

    final Paint paint = Paint()
      ..isAntiAlias = true
      ..style = PaintingStyle.fill;

    for (final Tsl7tkSvgPathLayer layer in vector.layers) {
      paint.color = layer.color;
      canvas.drawPath(layer.path, paint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _Tsl7tkSvgPainter oldDelegate) {
    return oldDelegate.vector != vector;
  }
}
