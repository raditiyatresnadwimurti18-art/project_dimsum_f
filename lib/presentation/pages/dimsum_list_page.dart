import 'package:flutter/material.dart';
import '../../data/models/dimsum_model.dart';
import '../../data/repositories/dimsum_repository.dart';
import '../widgets/dimsum_card.dart';

/// The main dashboard page displaying list of dimsum with search, refresh and grid representation.
class DimsumListPage extends StatefulWidget {
  const DimsumListPage({super.key});

  @override
  State<DimsumListPage> createState() => _DimsumListPageState();
}

class _DimsumListPageState extends State<DimsumListPage> {
  final DimsumRepository _repository = DimsumRepository();
  
  List<DimsumModel> _allDimsums = [];
  List<DimsumModel> _filteredDimsums = [];
  bool _isLoading = true;
  String? _errorMessage;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadDimsum();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Fetches dimsum from repository and updates state.
  Future<void> _loadDimsum() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final dimsums = await _repository.getAllDimsum();
      setState(() {
        _allDimsums = dimsums;
        _filterDimsums(_searchController.text);
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  /// Filters dimsum list dynamically based on user search queries.
  void _filterDimsums(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredDimsums = _allDimsums;
      } else {
        _filteredDimsums = _allDimsums
            .where((item) => item.nama.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.restaurant, size: 24, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            const Text(
              'Dimsum Premium',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Segarkan data',
            onPressed: _loadDimsum,
          ),
        ],
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              // Search Input field
              TextField(
                controller: _searchController,
                onChanged: _filterDimsums,
                decoration: InputDecoration(
                  hintText: 'Cari dimsum kesukaanmu...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            _filterDimsums('');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: theme.primaryColor.withValues(alpha: 0.5),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // Dynamic States Section
              Expanded(
                child: _buildBody(theme),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the dynamic content body based on page state.
  Widget _buildBody(ThemeData theme) {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: theme.primaryColor,
              strokeWidth: 3.5,
            ),
            const SizedBox(height: 16),
            const Text(
              'Mengambil menu dimsum...',
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.cloud_off,
                size: 72,
                color: theme.colorScheme.error.withValues(alpha: 0.8),
              ),
              const SizedBox(height: 16),
              const Text(
                'Koneksi Bermasalah',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _loadDimsum,
                icon: const Icon(Icons.replay),
                label: const Text('Coba Lagi'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_filteredDimsums.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 72,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            const Text(
              'Menu Tidak Ditemukan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Coba cari dengan kata kunci lain.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    // Grid layout that adjusts columns depending on screen size.
    return RefreshIndicator(
      color: theme.primaryColor,
      onRefresh: _loadDimsum,
      child: GridView.builder(
        padding: const EdgeInsets.only(bottom: 24),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 220,
          childAspectRatio: 0.72,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
        ),
        itemCount: _filteredDimsums.length,
        itemBuilder: (context, index) {
          final dimsum = _filteredDimsums[index];
          return DimsumCard(dimsum: dimsum);
        },
      ),
    );
  }
}
