import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:gal/gal.dart';
import 'poses.dart';

late List<CameraDescription> cameras;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  cameras = await availableCameras();
  runApp(const PoseCameraApp());
}

class PoseCameraApp extends StatelessWidget {
  const PoseCameraApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pose Camera',
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      home: const CategoryScreen(),
    );
  }
}

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final names = poseCategories.keys.toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Pose Camera')),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, i) => ListTile(
          title: Text(names[i], style: const TextStyle(fontSize: 20)),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.push(context, MaterialPageRoute(
            builder: (_) => PoseListScreen(category: names[i]))),
        ),
      ),
    );
  }
}

class PoseListScreen extends StatelessWidget {
  final String category;
  const PoseListScreen({super.key, required this.category});
  @override
  Widget build(BuildContext context) {
    final poses = poseCategories[category]!;
    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: ListView.builder(
        itemCount: poses.length,
        itemBuilder: (context, i) => ListTile(
          title: Text(poses[i].name),
          subtitle: Text(poses[i].tip),
          onTap: () => Navigator.push(context, MaterialPageRoute(
            builder: (_) => CameraScreen(pose: poses[i]))),
        ),
      ),
    );
  }
}

class CameraScreen extends StatefulWidget {
  final Pose pose;
  const CameraScreen({super.key, required this.pose});
  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraController controller;
  bool ready = false;
  int camIndex = 0;

  @override
  void initState() {
    super.initState();
    start();
  }

  Future<void> start() async {
    controller = CameraController(cameras[camIndex], ResolutionPreset.high);
    await controller.initialize();
    if (mounted) setState(() => ready = true);
  }

  Future<void> flip() async {
    camIndex = (camIndex + 1) % cameras.length;
    setState(() => ready = false);
    await controller.dispose();
    await start();
  }

  Future<void> shoot() async {
    final file = await controller.takePicture();
    await Gal.putImage(file.path);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Photo saved to gallery')));
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!ready) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(title: Text(widget.pose.name)),
      body: Stack(
        fit: StackFit.expand,
        children: [
          CameraPreview(controller),
          CustomPaint(painter: OutlinePainter(widget.pose.points)),
          Positioned(
            top: 12, left: 12, right: 12,
            child: Container(
              padding: const EdgeInsets.all(8),
              color: Colors.black54,
              child: Text(widget.pose.tip, style: const TextStyle(color: Colors.white, fontSize: 16)),
            ),
          ),
        ],
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(heroTag: 'flip', onPressed: flip, child: const Icon(Icons.flip_camera_android)),
          const SizedBox(width: 24),
          FloatingActionButton.large(heroTag: 'shoot', onPressed: shoot, child: const Icon(Icons.camera_alt)),
        ],
      ),
    );
  }
}

class OutlinePainter extends CustomPainter {
  final List<List<double>> points;
  OutlinePainter(this.points);
  @override
  void paint(Canvas canvas, Size size) {
    final dot = Paint()..color = Colors.white.withOpacity(0.9)..style = PaintingStyle.fill;
    final line = Paint()
      ..color = Colors.white.withOpacity(0.7)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    final offsets = points.map((p) => Offset(p[0] * size.width, p[1] * size.height)).toList();
    for (var i = 0; i < offsets.length - 1; i++) {
      canvas.drawLine(offsets[i], offsets[i + 1], line);
    }
    for (final o in offsets) {
      canvas.drawCircle(o, 8, dot);
    }
  }
  @override
  bool shouldRepaint(covariant OutlinePainter old) => false;
}
