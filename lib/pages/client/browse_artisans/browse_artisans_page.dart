import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/empty_state_widget.dart';
import 'bloc/browse_artisans_bloc.dart';
import 'bloc/browse_artisans_event.dart';
import 'bloc/browse_artisans_state.dart';

class BrowseArtisansPage extends StatefulWidget {
  final String? initialCategoryId;
  const BrowseArtisansPage({super.key, this.initialCategoryId});

  @override
  State<BrowseArtisansPage> createState() => _BrowseArtisansPageState();
}

class _BrowseArtisansPageState extends State<BrowseArtisansPage> {
  @override
  void initState() {
    super.initState();
    context.read<BrowseArtisansBloc>().add(
      BrowseArtisansLoaded(categoryId: widget.initialCategoryId),
    );
  }

  void _showFilterSheet() {
    double? rating;
    double? distance;
    double? price;
    bool available = false;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filters',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 16),
              const Text('Minimum Rating'),
              Slider(
                value: rating ?? 0,
                min: 0,
                max: 5,
                divisions: 10,
                label: (rating ?? 0).toStringAsFixed(1),
                onChanged: (val) => setModalState(() => rating = val),
              ),
              const Text('Max Distance (km)'),
              Slider(
                value: distance ?? 50,
                min: 1,
                max: 100,
                divisions: 20,
                label: '${(distance ?? 50).toInt()} km',
                onChanged: (val) => setModalState(() => distance = val),
              ),
              const Text('Max Price (R/hr)'),
              Slider(
                value: price ?? 500,
                min: 50,
                max: 2000,
                divisions: 39,
                label: 'R${(price ?? 500).toInt()}',
                onChanged: (val) => setModalState(() => price = val),
              ),
              SwitchListTile(
                title: const Text('Available now'),
                value: available,
                onChanged: (val) => setModalState(() => available = val),
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    context.read<BrowseArtisansBloc>().add(
                      BrowseArtisansFilterUpdated(
                        minRating: rating,
                        maxDistance: distance,
                        maxPrice: price,
                        availableOnly: available,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Apply Filters'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Browse Artisans'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterSheet,
          ),
        ],
      ),
      body: BlocBuilder<BrowseArtisansBloc, BrowseArtisansState>(
        builder: (context, state) {
          if (state.status == BrowseArtisansStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.artisans.isEmpty) {
            return const Center(
              child: EmptyStateWidget(
                icon: Icons.people_outline,
                title: 'No artisans found',
                subtitle: 'Try adjusting your filters.',
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<BrowseArtisansBloc>().add(
                const BrowseArtisansRefreshed(),
              );
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.artisans.length,
              itemBuilder: (context, index) {
                final artisan = state.artisans[index];
                return _ArtisanListTile(
                  artisan: artisan,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.artisanPublicProfile,
                    arguments: artisan,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _ArtisanListTile extends StatelessWidget {
  final PublicArtisan artisan;
  final VoidCallback onTap;
  const _ArtisanListTile({required this.artisan, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.primary.withValues(alpha: 0.1),
              backgroundImage: artisan.avatarUrl != null
                  ? NetworkImage(artisan.avatarUrl!)
                  : null,
              child: artisan.avatarUrl == null
                  ? Text(
                      artisan.fullName.isNotEmpty
                          ? artisan.fullName[0].toUpperCase()
                          : '?',
                      style: const TextStyle(
                        fontSize: 20,
                        color: AppColors.primary,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    artisan.fullName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (artisan.skillCategories.isNotEmpty)
                    Text(
                      artisan.skillCategories.join(', '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: AppColors.tierGold,
                        size: 16,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        artisan.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${artisan.completedJobs} jobs',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.tertiaryText,
                        ),
                      ),
                      if (artisan.distance != null) ...[
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: AppColors.tertiaryText,
                        ),
                        Text(
                          '${artisan.distance!.toStringAsFixed(1)} km',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.tertiaryText,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Column(
              children: [
                if (artisan.isAvailable)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Available',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.success,
                      ),
                    ),
                  ),
                const SizedBox(height: 4),
                const Icon(Icons.chevron_right, color: AppColors.tertiaryText),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
