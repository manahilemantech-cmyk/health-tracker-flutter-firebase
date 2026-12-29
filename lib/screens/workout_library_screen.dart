
import 'package:flutter/material.dart';

class WorkoutLibraryScreen extends StatefulWidget {
  final VoidCallback onBack;
  final ValueChanged<String> onOpenWorkoutDetail;

  const WorkoutLibraryScreen({
    super.key,
    required this.onBack,
    required this.onOpenWorkoutDetail,
  });

  @override
  State<WorkoutLibraryScreen> createState() =>
      _WorkoutLibraryScreenState();
}

class _WorkoutLibraryScreenState
    extends State<WorkoutLibraryScreen> {
  static const Color orange = Color(0xFFFF6538);
  static const Color dark = Color(0xFF263344);
  static const Color muted = Color(0xFF7B8798);
  static const Color background = Color(0xFFF5F6F8);

  final TextEditingController _searchController =
  TextEditingController();

  String _selectedCategory = 'For you';
  String _searchQuery = '';

  final List<String> _categories = [
    'For you',
    'Walking',
    'Cardio',
    'Strength',
    'Yoga',
    'Home',
  ];

  final List<WorkoutLibraryItem> _workouts = const [
    WorkoutLibraryItem(
      title: 'Full Body Strength',
      tag: "TODAY'S PICK",
      duration: '28 min',
      level: 'Beginner',
      category: 'Strength',
      location: 'Home',
      image:
      'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=900&fit=crop',
      icon: Icons.fitness_center_rounded,
    ),
    WorkoutLibraryItem(
      title: 'Outdoor Walking',
      tag: 'LOW IMPACT',
      duration: '30–60 min',
      level: 'All levels',
      category: 'Walking',
      location: 'Outdoor',
      image:
      'https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?w=500&fit=crop',
      icon: Icons.directions_walk_rounded,
    ),
    WorkoutLibraryItem(
      title: 'Morning Mobility',
      tag: 'LOW IMPACT',
      duration: '18 min',
      level: 'Beginner',
      category: 'Yoga',
      location: 'Home',
      image:
      'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=500&fit=crop',
      icon: Icons.self_improvement_rounded,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<WorkoutLibraryItem> get _filteredWorkouts {
    return _workouts.where((workout) {
      final matchesSearch =
          workout.title.toLowerCase().contains(_searchQuery) ||
              workout.category.toLowerCase().contains(_searchQuery) ||
              workout.level.toLowerCase().contains(_searchQuery);

      final matchesCategory =
          _selectedCategory == 'For you' ||
              workout.category == _selectedCategory ||
              workout.location == _selectedCategory ||
              (_selectedCategory == 'Cardio' &&
                  workout.category == 'Walking');

      return matchesSearch && matchesCategory;
    }).toList();
  }

  Widget _header() {
    return Row(
      children: [
        InkWell(
          onTap: widget.onBack,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: dark,
              size: 17,
            ),
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'MOVE YOUR WAY',
                style: TextStyle(
                  color: muted,
                  fontSize: 10,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Workout library',
                style: TextStyle(
                  color: dark,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            color: dark,
          ),
        ),
      ],
    );
  }

  Widget _searchBar() {
    return Container(
      height: 49,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFE9EAEE),
        ),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value.trim().toLowerCase();
          });
        },
        style: const TextStyle(
          fontSize: 13,
          color: dark,
        ),
        decoration: const InputDecoration(
          hintText: 'Find a workout',
          hintStyle: TextStyle(
            fontSize: 12,
            color: muted,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: muted,
            size: 21,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            vertical: 15,
          ),
        ),
      ),
    );
  }

  Widget _categoryFilters() {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (context, index) =>
        const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final selected = _selectedCategory == category;

          return InkWell(
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
            },
            borderRadius: BorderRadius.circular(22),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
              ),
              decoration: BoxDecoration(
                color: selected ? dark : Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: selected
                      ? dark
                      : const Color(0xFFE9EAEE),
                ),
              ),
              child: Text(
                category,
                style: TextStyle(
                  color: selected ? Colors.white : dark,
                  fontSize: 11,
                  fontWeight: selected
                      ? FontWeight.w700
                      : FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _workoutCard(WorkoutLibraryItem workout) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: () {
          widget.onOpenWorkoutDetail(workout.title);
        },
        borderRadius: BorderRadius.circular(18),
        child: Container(
          height: 110,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: const Color(0xFFECEEF1),
            ),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 98,
                  height: 94,
                  child: Image.network(
                    workout.image,
                    fit: BoxFit.cover,
                    errorBuilder: (
                        context,
                        error,
                        stackTrace,
                        ) {
                      return Container(
                        color: const Color(0xFFFFF1EA),
                        child: Icon(
                          workout.icon,
                          color: orange,
                          size: 38,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      workout.tag,
                      style: const TextStyle(
                        color: orange,
                        fontSize: 9,
                        letterSpacing: 0.8,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      workout.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      '${workout.duration} · ${workout.level}',
                      style: const TextStyle(
                        color: muted,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              const Icon(
                Icons.chevron_right_rounded,
                color: dark,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _recommendedSection() {
    final workouts = _filteredWorkouts;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recommended',
              style: TextStyle(
                color: dark,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  _selectedCategory = 'For you';
                  _searchQuery = '';
                  _searchController.clear();
                });
              },
              child: const Text(
                'See all',
                style: TextStyle(
                  color: orange,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (workouts.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.search_off_rounded,
                  color: muted,
                  size: 38,
                ),
                SizedBox(height: 10),
                Text(
                  'No workouts found',
                  style: TextStyle(
                    color: dark,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Try another workout or category.',
                  style: TextStyle(
                    color: muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          )
        else
          ...workouts.map(
                (workout) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _workoutCard(workout),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          16,
          16,
          16,
          28,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            const SizedBox(height: 24),
            _searchBar(),
            const SizedBox(height: 13),
            _categoryFilters(),
            const SizedBox(height: 25),
            _recommendedSection(),
          ],
        ),
      ),
    );
  }
}

class WorkoutLibraryItem {
  final String title;
  final String tag;
  final String duration;
  final String level;
  final String category;
  final String location;
  final String image;
  final IconData icon;

  const WorkoutLibraryItem({
    required this.title,
    required this.tag,
    required this.duration,
    required this.level,
    required this.category,
    required this.location,
    required this.image,
    required this.icon,
  });
}
