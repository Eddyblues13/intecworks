import 'package:flutter/material.dart';
import 'package:intecworks/common/apis/client_api.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/info_row.dart';
import 'package:intecworks/common/widgets/status_badge.dart';

class ClientJobDetailPage extends StatefulWidget {
  final Job job;
  const ClientJobDetailPage({super.key, required this.job});

  @override
  State<ClientJobDetailPage> createState() => _ClientJobDetailPageState();
}

class _ClientJobDetailPageState extends State<ClientJobDetailPage> {
  late Job _job;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _job = widget.job;
    _fetchDetail();
  }

  Future<void> _fetchDetail() async {
    try {
      final json = await ClientAPI.getJobDetail(_job.id);
      if (json.isNotEmpty) {
        setState(() => _job = Job.fromJson(json));
      }
    } catch (_) {
      // keep the passed-in job
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Job Details'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _fetchDetail,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // ── Header card ──
                  _buildHeaderCard(),
                  const SizedBox(height: 16),

                  // ── Description ──
                  _buildSection('Description', _job.description),
                  const SizedBox(height: 16),

                  // ── Details ──
                  _buildDetailsCard(),
                  const SizedBox(height: 16),

                  // ── Images ──
                  if (_job.images.isNotEmpty) ...[
                    _buildImagesSection(),
                    const SizedBox(height: 16),
                  ],

                  // ── Actions ──
                  ..._buildActions(),
                ],
              ),
            ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Job #${_job.id.length > 8 ? _job.id.substring(0, 8) : _job.id}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              StatusBadge.fromJobStatus(_job.status),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _job.categoryId,
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Container(
      width: double.infinity,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.secondaryText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsCard() {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Details',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const Divider(height: 24),
          InfoRow(label: 'Location', value: _job.location),
          InfoRow(label: 'Type', value: _job.jobType.name),
          if (_job.scopeClassification != null)
            InfoRow(label: 'Scope', value: _job.scopeClassification!.name),
          InfoRow(label: 'Created', value: _formatDate(_job.createdAt)),
          if (_job.acceptedAt != null)
            InfoRow(label: 'Accepted', value: _formatDate(_job.acceptedAt)),
          if (_job.startedAt != null)
            InfoRow(label: 'Started', value: _formatDate(_job.startedAt)),
          if (_job.completedAt != null)
            InfoRow(label: 'Completed', value: _formatDate(_job.completedAt)),
        ],
      ),
    );
  }

  Widget _buildImagesSection() {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Photos',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _job.images.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    _job.images[i],
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 100,
                      height: 100,
                      color: AppColors.scaffoldBackground,
                      child: const Icon(Icons.broken_image),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildActions() {
    final actions = <Widget>[];
    final statusName = _job.status.name;

    // View applicants
    if (statusName.contains('pending') ||
        statusName.contains('open') ||
        statusName == 'created') {
      actions.add(
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.people),
            label: const Text('View Applicants'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.clientJobApplicants,
              arguments: _job,
            ),
          ),
        ),
      );
      actions.add(const SizedBox(height: 12));
    }

    // Quote review
    if (statusName.contains('quoted') || statusName.contains('quoteReady')) {
      actions.add(
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.receipt_long),
            label: const Text('Review Quote'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.quoteReview,
              arguments: _job,
            ),
          ),
        ),
      );
      actions.add(const SizedBox(height: 12));
    }

    // Track job
    if (statusName.contains('inProgress') ||
        statusName.contains('active') ||
        statusName == 'workInProgress') {
      actions.add(
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.timeline),
            label: const Text('Track Progress'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.info,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.jobTracking,
              arguments: _job,
            ),
          ),
        ),
      );
      actions.add(const SizedBox(height: 12));
    }

    return actions;
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'N/A';
    return '${date.day}/${date.month}/${date.year}';
  }
}
