import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:security_system/router.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:security_system/core/data/sharepref/app_share_pref.dart';
import 'package:security_system/core/network/api_state.dart';
import 'package:security_system/core/provider/providers.dart';
import 'package:security_system/features/attandance/presentation/controller/attandance_controller.dart';

class AttandancePage extends ConsumerStatefulWidget {
  const AttandancePage({super.key});

  @override
  ConsumerState<AttandancePage> createState() => _AttandancePageState();
}

class _AttandancePageState extends ConsumerState<AttandancePage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  String _monthParamOf(DateTime d) => DateFormat('MM/yyyy').format(DateTime(d.year, d.month));

  @override
  void initState() {
    super.initState();
    _fetchForMonth(_focusedDay);
  }

  void _fetchForMonth(DateTime month) {
    final sp = ref.read(appSharePrefProvider);
    final userId = sp.getInt(key: AppSharePrefKey.userId) ?? 6;
    ref.read(attandanceControllerProvider.notifier)
        .getAttandance(userId, _monthParamOf(month));
  }


  String _hourLabel(double? h) {
    if (h == null) return '';
    if (h==0) return '';
    final isInt = (h % 1) == 0;
    return '${isInt ? h.toStringAsFixed(0) : h.toStringAsFixed(1)}h';
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(attandanceControllerProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: Text('Bảng chấm công'),
        centerTitle: true,
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Lỗi: $e')),
        data: (state) {
          if (state == null) {
            return const Center(child: Text('Đang sẵn sàng...'));
          }
          if (state is APIErrorState) {
            return Center(child: Text('Lỗi tải dữ liệu'));
          }
          if (state is! APISuccessState) {
            return const Center(child: Text('Không có dữ liệu.'));
          }

          final entity = state.data;
          final days = entity.workByDay;
          final totalMonth = entity.totalHoursByMonth as double;

          final Map<DateTime, double> hoursByDay = {};
          for (final it in days) {
            final d = DateTime.parse(it.day).toLocal();
            final key = DateTime(d.year, d.month, d.day);
            hoursByDay[key] = it.totalWorkHours;
          }


          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              TableCalendar(
                firstDay: DateTime(2020),
                lastDay: DateTime(2100),
                focusedDay: _focusedDay,
                calendarFormat: CalendarFormat.month,
                availableGestures: AvailableGestures.horizontalSwipe,
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
                startingDayOfWeek: StartingDayOfWeek.monday,
                selectedDayPredicate: (d) =>
                _selectedDay != null &&
                    d.year == _selectedDay!.year &&
                    d.month == _selectedDay!.month &&
                    d.day == _selectedDay!.day,
                onDaySelected: (sel, foc) {
                  setState(() {
                    _selectedDay = sel;
                    _focusedDay = foc;
                  });
                },
                onPageChanged: (newMonth) {
                  setState(() => _focusedDay = newMonth);
                  _fetchForMonth(newMonth);
                },

                calendarBuilders: CalendarBuilders(
                  defaultBuilder: (context, day, focusedDay) =>
                      _buildCell(day, hoursByDay[DateTime(day.year, day.month, day.day)], false),
                  outsideBuilder: (context, day, focusedDay) =>
                      _buildCell(day, hoursByDay[DateTime(day.year, day.month, day.day)], true),
                  todayBuilder: (context, day, focusedDay) =>
                      _buildCell(day, hoursByDay[DateTime(day.year, day.month, day.day)], false, isToday: true),
                  selectedBuilder: (context, day, focusedDay) =>
                      _buildCell(day, hoursByDay[DateTime(day.year, day.month, day.day)], false, isSelected: true),
                ),
              ),
              const SizedBox(height: 16),
              _LegendAndProgress(
                actualHours: totalMonth,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCell(DateTime day, double? hours, bool isOutside, {bool isToday = false, bool isSelected = false}) {
    return GestureDetector(
      onTap: !isOutside ? (){
        _selectedDay = day;
        context.push(AppRoute.attandanceDetail.getPath, extra: _selectedDay);
      } : null,
      child: Container(
        height: 48,
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.black87 : (isToday ? Colors.green : Colors.grey.shade200),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 6, top: 4,
              child: Text(
                '${day.day}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: isOutside ? Colors.black26 : Colors.black87,
                ),
              ),
            ),
            Positioned(
              left: 6, bottom: 4,
              child: Text(
                _hourLabel(hours),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isOutside ? Colors.black26 : Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendAndProgress extends StatelessWidget {
  const _LegendAndProgress({
    required this.actualHours,
  });

  final double actualHours;

  String _fmt(double n) => (n % 1 == 0) ? n.toStringAsFixed(0) : n.toStringAsFixed(1);

  @override
  Widget build(BuildContext context) {
    final standardHours = 22 * 8.0;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E5E5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.event_note, size: 18, color: Colors.black87),
              SizedBox(width: 6),
              Text('Công chuẩn', style: TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              color: Colors.green,
              value: actualHours / standardHours,
              minHeight: 10,
              backgroundColor: Colors.grey.shade300,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('Chuẩn: ${_fmt(standardHours)}h'),
              const Spacer(),
              Text('Thực tế: ${_fmt(actualHours)}h',
                  style: const TextStyle(fontWeight: FontWeight.w700, color: Colors.green)),
            ],
          ),
        ],
      ),
    );
  }
}
