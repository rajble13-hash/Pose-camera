This file holds the categories and poses. Each pose has a name, a tip, and a simple outline drawn as points.
class Pose {
  final String name;
  final String tip;
  final List<List<double>> points;
  const Pose(this.name, this.tip, this.points);
}

// Points are [x, y] from 0 to 1 on the screen: head, neck, shoulders, hands, hips, feet.
const Map<String, List<Pose>> poseCategories = {
  'Selfie': [
    Pose('Head tilt', 'Tilt your head a little and smile.', [[0.5, 0.30], [0.5, 0.42], [0.35, 0.50], [0.65, 0.50]]),
    Pose('Chin down', 'Hold the phone slightly above eye level.', [[0.5, 0.28], [0.5, 0.40], [0.33, 0.50], [0.67, 0.50]]),
    Pose('Side glance', 'Turn your face a bit and look away.', [[0.48, 0.30], [0.5, 0.42], [0.36, 0.50], [0.64, 0.50]]),
  ],
  'Solo': [
    Pose('Standing relaxed', 'One hand in pocket, weight on one leg.', [[0.5, 0.18], [0.5, 0.28], [0.38, 0.34], [0.62, 0.34], [0.5, 0.55], [0.44, 0.88], [0.56, 0.88]]),
    Pose('Walking', 'Take a slow step forward.', [[0.5, 0.18], [0.5, 0.28], [0.38, 0.34], [0.62, 0.34], [0.5, 0.55], [0.40, 0.88], [0.60, 0.85]]),
    Pose('Sitting', 'Sit on a step with your hands on your knees.', [[0.5, 0.30], [0.5, 0.40], [0.38, 0.46], [0.62, 0.46], [0.5, 0.62], [0.40, 0.88], [0.60, 0.88]]),
  ],
  'Mirror selfie': [
    Pose('Phone at chest', 'Hold the phone at chest height.', [[0.5, 0.20], [0.5, 0.30], [0.38, 0.36], [0.62, 0.36], [0.5, 0.56], [0.44, 0.88], [0.56, 0.88]]),
    Pose('Phone at face', 'Hide half your face behind the phone.', [[0.5, 0.20], [0.5, 0.30], [0.38, 0.36], [0.62, 0.36], [0.5, 0.56], [0.44, 0.88], [0.56, 0.88]]),
    Pose('Side turn', 'Turn your body sideways to the mirror.', [[0.5, 0.20], [0.5, 0.30], [0.42, 0.36], [0.58, 0.36], [0.5, 0.56], [0.46, 0.88], [0.54, 0.88]]),
  ],
  'Gym': [
    Pose('Flex', 'Flex one arm and look at the camera.', [[0.5, 0.18], [0.5, 0.28], [0.34, 0.34], [0.66, 0.34], [0.5, 0.55], [0.42, 0.88], [0.58, 0.88]]),
    Pose('Weights in hand', 'Hold a dumbbell at your side.', [[0.5, 0.18], [0.5, 0.28], [0.36, 0.34], [0.64, 0.34], [0.5, 0.55], [0.44, 0.88], [0.56, 0.88]]),
    Pose('Rest on bench', 'Sit on the bench and lean forward.', [[0.5, 0.30], [0.5, 0.40], [0.38, 0.46], [0.62, 0.46], [0.5, 0.62], [0.42, 0.88], [0.58, 0.88]]),
  ],
};
