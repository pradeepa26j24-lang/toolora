import 'package:material_ui/material_ui.dart';

import '../core/data/traditional_tools_data.dart';
import '../models/traditional_tool.dart';
import '../theme/app_theme.dart';
import '../widgets/tool_illustration.dart';

class ToolGalleryScreen extends StatefulWidget {
  const ToolGalleryScreen({
    super.key,
    this.tools = TraditionalToolsData.tools,
    this.initialIndex = 0,
  });

  final List<TraditionalTool> tools;
  final int initialIndex;

  @override
  State<ToolGalleryScreen> createState() => _ToolGalleryScreenState();
}

class _ToolGalleryScreenState extends State<ToolGalleryScreen> {
  late final PageController _pageController;
  late final TransformationController _transformationController;
  late int _currentIndex;
  double _currentScale = 1.0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, widget.tools.length - 1);
    _pageController = PageController(initialPage: _currentIndex);
    _transformationController = TransformationController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  void _setZoom(double scale) {
    final clamped = scale.clamp(1.0, 4.0);
    setState(() {
      _currentScale = clamped;
      _transformationController.value = Matrix4.diagonal3Values(
        clamped,
        clamped,
        1.0,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final tool = widget.tools[_currentIndex];

    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        backgroundColor: AppColors.darkBg,
        foregroundColor: AppColors.cream,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tool.name,
              style: const TextStyle(
                color: AppColors.cream,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              '${_currentIndex + 1} of ${widget.tools.length} • ${tool.category}',
              style: const TextStyle(
                color: AppColors.beigeBorder,
                fontSize: 12,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            key: const Key('gallery_zoom_out'),
            tooltip: 'Zoom out',
            icon: const Icon(Icons.zoom_out_rounded),
            onPressed: () => _setZoom(_currentScale - 0.5),
          ),
          IconButton(
            key: const Key('gallery_zoom_reset'),
            tooltip: 'Reset zoom',
            icon: const Icon(Icons.fit_screen_rounded),
            onPressed: () => _setZoom(1.0),
          ),
          IconButton(
            key: const Key('gallery_zoom_in'),
            tooltip: 'Zoom in',
            icon: const Icon(Icons.zoom_in_rounded),
            onPressed: () => _setZoom(_currentScale + 0.5),
          ),
        ],
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.tools.length,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
          _setZoom(1.0);
        },
        itemBuilder: (context, index) {
          final item = widget.tools[index];
          return Center(
            child: InteractiveViewer(
              transformationController:
                  index == _currentIndex ? _transformationController : null,
              minScale: 0.8,
              maxScale: 4.0,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: ToolIllustration(
                  tool: item,
                  width: 340,
                  height: 340,
                  borderRadius: 24,
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Text(
            'Pinch or use zoom controls (${_currentScale.toStringAsFixed(1)}x) • Swipe for next tool',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.beigeBorder,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
