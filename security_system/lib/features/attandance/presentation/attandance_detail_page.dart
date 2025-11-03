import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:security_system/core/data/sharepref/app_share_pref.dart';
import 'package:security_system/core/provider/providers.dart';
import 'package:security_system/features/history/presentation/controller/history_controller.dart';
import 'package:security_system/core/network/api_state.dart';

class AttandanceDetailPage extends ConsumerStatefulWidget {
  const AttandanceDetailPage({
    super.key,
  });

  @override
  ConsumerState<AttandanceDetailPage> createState() => _AttandanceDetailPageState();
}

class _AttandanceDetailPageState extends ConsumerState<AttandanceDetailPage> {
  bool _loaded = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;

    final date = GoRouterState.of(context).extra as DateTime? ?? DateTime.now();
    final dateText = DateFormat('dd/MM/yyyy').format(date);

    final sharePref = ref.read(appSharePrefProvider);
    final userId = sharePref.getInt(key: AppSharePrefKey.userId) ?? 6;

    ref.read(historyControllerProvider.notifier).getHistory(userId, dateText);
    _loaded = true;
  }
  @override
  Widget build(BuildContext context) {
    final async = ref.watch(historyControllerProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Chi tiết chấm công', style: TextStyle(fontSize: 22),),
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 12,),
          Expanded(
            child: async.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Lỗi tải dữ liệu: $e')),
              data: (state) {
                if (state == null) {
                  return const Center(child: Text('Nhấn "Tìm kiếm" để tải dữ liệu.'));
                }

                if (state is APIErrorState) {
                  return Center(child: Text('Lỗi'));
                }

                if (state is APISuccessState) {
                  final list = (state.data as List<dynamic>? ?? []);

                  if (list.isEmpty) {
                    return const Center(child: Text('Không có dữ liệu.'));
                  }

                  return Container(
                    color: Colors.white,
                    child: ListView.separated(
                      itemCount: list.length,
                      separatorBuilder: (_, __) =>
                      const Divider(height: 1, color: Color(0xFFEFEFEF)),
                      itemBuilder: (context, index) {
                        final item = list[index];

                        final String eventTime = item.eventTime as String;
                        final String eventType = item.eventType as String;

                        return Container(
                          color: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Column(
                                children: [
                                  const SizedBox(height: 12),
                                  Container(
                                    width: 7,
                                    height: 7,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFBABABA),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    eventTime,
                                    style: const TextStyle(fontSize: 10, color: Colors.black87),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      eventType,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      "Học viện Công nghệ Bưu chính Viễn thông",
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }
                return const Center(child: Text('Không có dữ liệu.'));
              },
            ),
          ),
        ],
      ),
    );
  }
}
