import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/routes/names.dart';
import 'package:intecworks/common/values/colors.dart';
import 'package:intecworks/common/widgets/widgets.dart';
import 'bloc/incoming_requests_bloc.dart';
import 'bloc/incoming_requests_event.dart';
import 'bloc/incoming_requests_state.dart';

class IncomingRequestsPage extends StatefulWidget {
  const IncomingRequestsPage({super.key});

  @override
  State<IncomingRequestsPage> createState() => _IncomingRequestsPageState();
}

class _IncomingRequestsPageState extends State<IncomingRequestsPage> {
  @override
  void initState() {
    super.initState();
    context.read<IncomingRequestsBloc>().add(const IncomingRequestsLoaded());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: const Text('Material Requests'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.whiteText,
      ),
      body: BlocBuilder<IncomingRequestsBloc, IncomingRequestsState>(
        builder: (context, state) {
          if (state.status == IncomingRequestsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == IncomingRequestsStatus.error) {
            return Center(
              child: EmptyStateWidget(
                icon: Icons.error_outline,
                title: 'Something went wrong',
                subtitle: state.errorMessage ?? 'Please try again.',
              ),
            );
          }
          if (state.requests.isEmpty) {
            return const Center(
              child: EmptyStateWidget(
                icon: Icons.inbox_outlined,
                title: 'No Material Requests',
                subtitle: 'New requests from artisans will appear here.',
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              context
                  .read<IncomingRequestsBloc>()
                  .add(const IncomingRequestsRefreshed());
            },
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.requests.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final req = state.requests[index];
                return _RequestCard(request: req);
              },
            ),
          );
        },
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  final MaterialRequest request;
  const _RequestCard({required this.request});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.materialRequestDetail,
          arguments: request,
        );
      },
      child: Container(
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Request #${request.id.length > 8 ? request.id.substring(0, 8) : request.id}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryText,
                  ),
                ),
                StatusBadge(
                  label: request.status.name,
                  color: _statusColor(request.status),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${request.items.length} item(s) requested',
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.secondaryText,
              ),
            ),
            const SizedBox(height: 4),
            if (request.items.isNotEmpty)
              Text(
                request.items.map((i) => i.name).join(', '),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.tertiaryText,
                ),
              ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (request.createdAt != null)
                  Text(
                    _formatDate(request.createdAt!),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.tertiaryText,
                    ),
                  ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: AppColors.tertiaryText,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _statusColor(MaterialRequestStatus status) {
    switch (status) {
      case MaterialRequestStatus.pending:
        return AppColors.warning;
      case MaterialRequestStatus.quotesReceived:
        return AppColors.info;
      case MaterialRequestStatus.supplierSelected:
      case MaterialRequestStatus.funded:
        return AppColors.success;
      case MaterialRequestStatus.fulfilled:
        return AppColors.primary;
      case MaterialRequestStatus.cancelled:
        return AppColors.error;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
