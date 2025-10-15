class AppConstants {
  // App Info
  static const String appName = 'Outsy';
  static const String appVersion = '1.0.0';
  
  // Activities
  static const List<String> activities = [
    'Hike',
    'Climb', 
    'Ski',
    'Run'
  ];
  
  static const List<String> activityTypes = activities;
  
  // Pace Options
  static const List<String> paceOptions = [
    'Slow',
    'Moderate',
    'Fast'
  ];
  
  // Vibe Tags
  static const List<String> vibeTags = [
    'Chill',
    'Training-focused',
    'Social',
    'Early-riser',
    'Adventure-seeker',
    'Photography',
    'Nature-lover',
    'Fitness-focused'
  ];
  
  // Cities (Mock data)
  static const List<String> cities = [
    'San Francisco',
    'Los Angeles',
    'Seattle',
    'Denver',
    'Portland',
    'Austin',
    'Boulder',
    'Salt Lake City'
  ];
  
  // Waiver Text
  static const String waiverText = '''
By participating in outdoor activities through Outsy, I acknowledge that:

1. Outdoor activities involve inherent risks including but not limited to injury, illness, or death.

2. I voluntarily assume all risks associated with participation.

3. I release Outsy and its users from any liability for injuries or damages.

4. I am physically and mentally capable of participating in the selected activities.

5. I will follow all safety guidelines and instructions provided by trip hosts.

I have read and understand this waiver and agree to its terms.
''';
  
  // Safety Guidelines
  static const String safetyGuidelines = '''
# Safety Guidelines

## Before the Trip
- Research the activity and location
- Check weather conditions
- Inform someone of your plans
- Bring appropriate gear

## During the Trip
- Stay with the group
- Follow the host's instructions
- Communicate any concerns immediately
- Respect the environment

## Emergency Procedures
- Call 911 for emergencies
- Have emergency contacts readily available
- Know your location and nearest exit routes

## Reporting Issues
- Report unsafe behavior immediately
- Use the in-app reporting feature
- Contact support for serious concerns
''';
}