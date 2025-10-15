import 'package:flutter/material.dart';
import '../../../data/datasources/mock_data_source.dart';
import '../../../data/models/trip_model.dart';
import '../../widgets/trip_card.dart';
import '../../widgets/filter_bottom_sheet.dart';
import '../trips/create_trip_screen.dart';

class TripFeedScreen extends StatefulWidget {
  const TripFeedScreen({super.key});

  @override
  State<TripFeedScreen> createState() => _TripFeedScreenState();
}

class _TripFeedScreenState extends State<TripFeedScreen> {
  final MockDataSource _dataSource = MockDataSource();
  List<TripModel> _trips = [];
  List<String> _selectedActivities = [];
  String? _selectedPace;
  List<String> _selectedVibes = [];

  @override
  void initState() {
    super.initState();
    _loadTrips();
  }

  void _loadTrips() {
    setState(() {
      _trips = _dataSource.getUpcomingTrips();
      
      // Apply filters if any are selected
      if (_selectedActivities.isNotEmpty) {
        _trips = _trips.where((trip) => _selectedActivities.contains(trip.activity)).toList();
      }
      
      if (_selectedPace != null) {
        _trips = _trips.where((trip) => trip.pace == _selectedPace).toList();
      }
      
      if (_selectedVibes.isNotEmpty) {
        _trips = _trips.where((trip) {
          return trip.vibeTags.any((vibe) => _selectedVibes.contains(vibe));
        }).toList();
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
          _loadTrips();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Trips',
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
      body: _trips.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.explore_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No trips found',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Try adjusting your filters or create a new trip',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: () async {
                _loadTrips();
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _trips.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: TripCard(trip: _trips[index]),
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CreateTripScreen(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Create Trip'),
      ),
    );
  }
}