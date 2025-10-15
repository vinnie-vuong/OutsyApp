import 'package:flutter/material.dart';
import '../../../data/datasources/mock_data_source.dart';
import '../../../data/models/user_model.dart';
import '../../widgets/user_card.dart';
import '../../widgets/filter_bottom_sheet.dart';

class PeopleFeedScreen extends StatefulWidget {
  const PeopleFeedScreen({super.key});

  @override
  State<PeopleFeedScreen> createState() => _PeopleFeedScreenState();
}

class _PeopleFeedScreenState extends State<PeopleFeedScreen> {
  final MockDataSource _dataSource = MockDataSource();
  List<UserModel> _users = [];
  List<String> _selectedActivities = [];
  String? _selectedPace;
  List<String> _selectedVibes = [];

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  void _loadUsers() {
    setState(() {
      if (_selectedActivities.isEmpty && _selectedPace == null && _selectedVibes.isEmpty) {
        _users = _dataSource.users;
      } else {
        _users = _dataSource.getMatchingUsers(
          'current_user_id', // TODO: Get actual current user ID
          _selectedActivities.isEmpty ? ['Hike', 'Run', 'Climb'] : _selectedActivities,
          _selectedPace,
          _selectedVibes.isEmpty ? null : _selectedVibes,
        );
      }
    });
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheet(
        selectedActivities: _selectedActivities,
        selectedPace: _selectedPace,
        selectedVibes: _selectedVibes,
        onApplyFilters: (activities, pace, vibes) {
          setState(() {
            _selectedActivities = activities;
            _selectedPace = pace;
            _selectedVibes = vibes;
          });
          _loadUsers();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'People',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.filter_list),
                if (_selectedActivities.isNotEmpty || _selectedPace != null || _selectedVibes.isNotEmpty)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: _showFilterSheet,
          ),
        ],
      ),
      body: _users.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No people found',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Try adjusting your filters',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: () async {
                _loadUsers();
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _users.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: UserCard(user: _users[index]),
                  );
                },
              ),
            ),
    );
  }
}