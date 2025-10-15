import '../models/user_model.dart';
import '../models/trip_model.dart';
import '../../core/constants/app_constants.dart';

class MockDataSource {
  static final MockDataSource _instance = MockDataSource._internal();
  factory MockDataSource() => _instance;
  MockDataSource._internal();

  // Mock Users
  static final List<UserModel> _mockUsers = [
    UserModel(
      id: '1',
      name: 'Sarah Johnson',
      email: 'sarah@example.com',
      bio: 'Adventure enthusiast who loves exploring new trails and meeting fellow outdoor lovers!',
      city: 'San Francisco',
      profilePhotoUrl: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=400',
      activities: ['Hike', 'Run'],
      pace: 'Moderate',
      vibeTags: ['Social', 'Nature-lover', 'Photography'],
      isHost: true,
      isVettedHost: true,
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      lastActive: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    UserModel(
      id: '2',
      name: 'Mike Chen',
      email: 'mike@example.com',
      bio: 'Rock climbing instructor and weekend warrior. Always up for a challenge!',
      city: 'San Francisco',
      profilePhotoUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
      activities: ['Climb', 'Hike'],
      pace: 'Fast',
      vibeTags: ['Training-focused', 'Adventure-seeker'],
      isHost: true,
      isVettedHost: true,
      createdAt: DateTime.now().subtract(const Duration(days: 45)),
      lastActive: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    UserModel(
      id: '3',
      name: 'Emma Rodriguez',
      email: 'emma@example.com',
      bio: 'Yoga instructor who enjoys peaceful hikes and sunrise adventures.',
      city: 'Los Angeles',
      profilePhotoUrl: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400',
      activities: ['Hike', 'Run'],
      pace: 'Slow',
      vibeTags: ['Chill', 'Early-riser', 'Nature-lover'],
      isHost: false,
      isVettedHost: false,
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      lastActive: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    UserModel(
      id: '4',
      name: 'Alex Thompson',
      email: 'alex@example.com',
      bio: 'Trail runner and photographer capturing the beauty of the outdoors.',
      city: 'Seattle',
      profilePhotoUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400',
      activities: ['Run', 'Hike'],
      pace: 'Fast',
      vibeTags: ['Training-focused', 'Photography', 'Early-riser'],
      isHost: false,
      isVettedHost: false,
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      lastActive: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    UserModel(
      id: '5',
      name: 'Lisa Park',
      email: 'lisa@example.com',
      bio: 'Ski instructor in winter, hiker in summer. Love meeting new people on adventures!',
      city: 'Denver',
      profilePhotoUrl: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400',
      activities: ['Ski', 'Hike'],
      pace: 'Moderate',
      vibeTags: ['Social', 'Adventure-seeker', 'Fitness-focused'],
      isHost: true,
      isVettedHost: true,
      createdAt: DateTime.now().subtract(const Duration(days: 60)),
      lastActive: DateTime.now().subtract(const Duration(hours: 6)),
    ),
  ];

  // Mock Trips
  static final List<TripModel> _mockTrips = [
    TripModel(
      id: '1',
      hostId: '1',
      title: 'Golden Gate Park Morning Hike',
      description: 'Join me for a peaceful morning hike through Golden Gate Park. We\'ll explore hidden trails and enjoy beautiful views of the city.',
      activity: 'Hike',
      dateTime: DateTime.now().add(const Duration(days: 3, hours: 8)),
      location: 'Golden Gate Park, San Francisco',
      maxGroupSize: 6,
      currentParticipants: 3,
      participantIds: ['2', '3', '4'],
      pendingRequestIds: [],
      pace: 'Moderate',
      vibeTags: ['Social', 'Nature-lover'],
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    TripModel(
      id: '2',
      hostId: '2',
      title: 'Beginner Rock Climbing at Castle Rock',
      description: 'Perfect for beginners! I\'ll provide all equipment and instruction. Come learn the basics of outdoor climbing in a safe environment.',
      activity: 'Climb',
      dateTime: DateTime.now().add(const Duration(days: 5, hours: 10)),
      location: 'Castle Rock State Park, CA',
      maxGroupSize: 4,
      currentParticipants: 2,
      participantIds: ['1', '5'],
      pendingRequestIds: ['3'],
      pace: 'Slow',
      vibeTags: ['Training-focused', 'Social'],
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    TripModel(
      id: '3',
      hostId: '5',
      title: 'Trail Running in Rocky Mountain National Park',
      description: 'High-altitude trail running adventure! Bring your A-game for this challenging but rewarding run through stunning mountain scenery.',
      activity: 'Run',
      dateTime: DateTime.now().add(const Duration(days: 7, hours: 6)),
      location: 'Rocky Mountain National Park, CO',
      maxGroupSize: 8,
      currentParticipants: 5,
      participantIds: ['2', '4', '1', '3'],
      pendingRequestIds: [],
      pace: 'Fast',
      vibeTags: ['Training-focused', 'Adventure-seeker', 'Early-riser'],
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
    TripModel(
      id: '4',
      hostId: '1',
      title: 'Sunset Photography Hike at Marin Headlands',
      description: 'Combine hiking with photography! We\'ll hike to the best sunset spots and I\'ll share photography tips along the way.',
      activity: 'Hike',
      dateTime: DateTime.now().add(const Duration(days: 10, hours: 17)),
      location: 'Marin Headlands, CA',
      maxGroupSize: 5,
      currentParticipants: 1,
      participantIds: [],
      pendingRequestIds: ['4', '5'],
      pace: 'Slow',
      vibeTags: ['Photography', 'Chill', 'Nature-lover'],
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
  ];

  List<UserModel> get users => List.unmodifiable(_mockUsers);
  List<TripModel> get trips => List.unmodifiable(_mockTrips);

  UserModel? getUserById(String id) {
    try {
      return _mockUsers.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }

  TripModel? getTripById(String id) {
    try {
      return _mockTrips.firstWhere((trip) => trip.id == id);
    } catch (e) {
      return null;
    }
  }

  List<UserModel> getUsersByActivity(String activity) {
    return _mockUsers.where((user) => user.activities.contains(activity)).toList();
  }

  List<TripModel> getTripsByActivity(String activity) {
    return _mockTrips.where((trip) => trip.activity == activity).toList();
  }

  List<TripModel> getUpcomingTrips() {
    final now = DateTime.now();
    return _mockTrips.where((trip) => trip.dateTime.isAfter(now) && trip.isActive).toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  List<UserModel> getMatchingUsers(String currentUserId, List<String> activities, String? pace, List<String>? vibeTags) {
    return _mockUsers.where((user) {
      if (user.id == currentUserId) return false;
      
      // Check for shared activities
      bool hasSharedActivity = user.activities.any((activity) => activities.contains(activity));
      if (!hasSharedActivity) return false;
      
      // Check pace compatibility (optional)
      if (pace != null && user.pace != pace) {
        // Allow some flexibility in pace matching
        const paceOrder = ['Slow', 'Moderate', 'Fast'];
        int userPaceIndex = paceOrder.indexOf(user.pace);
        int targetPaceIndex = paceOrder.indexOf(pace);
        if ((userPaceIndex - targetPaceIndex).abs() > 1) return false;
      }
      
      // Check vibe tags compatibility (optional)
      if (vibeTags != null && vibeTags.isNotEmpty) {
        bool hasSharedVibe = user.vibeTags.any((vibe) => vibeTags.contains(vibe));
        if (!hasSharedVibe) return false;
      }
      
      return true;
    }).toList();
  }

  List<UserModel> getAllUsers() {
    return List.from(_mockUsers);
  }
}