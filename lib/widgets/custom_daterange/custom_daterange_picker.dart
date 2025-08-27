import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomDateRangePicker extends StatefulWidget {
  final Color primaryColor;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  final Function(DateTime?, DateTime?) onDateRangeChanged;
  final String startDateLabel;
  final String endDateLabel;
  final String applyButtonText;

  const CustomDateRangePicker({
    super.key,
    required this.primaryColor,
    this.initialStartDate,
    this.initialEndDate,
    required this.onDateRangeChanged,
    this.startDateLabel = 'Start Date',
    this.endDateLabel = 'End Date',
    this.applyButtonText = 'Apply',
  });

  @override
  State<CustomDateRangePicker> createState() => _CustomDateRangePickerState();

  // Static method to show as popup
  static void showPopup(
    BuildContext context, {
    required Color primaryColor,
    DateTime? initialStartDate,
    DateTime? initialEndDate,
    required Function(DateTime?, DateTime?) onDateRangeChanged,
    String startDateLabel = 'Start Date',
    String endDateLabel = 'End Date',
    String applyButtonText = 'Apply',
    Offset? position,
  }) {
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (BuildContext context) {
        return Stack(
          children: [
            // Transparent barrier to close popup
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.transparent,
              ),
            ),
            // Popup positioned near the button
            Positioned(
              left: position?.dx ?? MediaQuery.of(context).size.width / 2 - 175,
              top: position?.dy ?? MediaQuery.of(context).size.height / 2 - 250,
              child: Material(
                color: Colors.transparent,
                child: CustomDateRangePicker(
                  primaryColor: primaryColor,
                  initialStartDate: initialStartDate,
                  initialEndDate: initialEndDate,
                  onDateRangeChanged: (start, end) {
                    onDateRangeChanged(start, end);
                    Navigator.of(context).pop();
                  },
                  startDateLabel: startDateLabel,
                  endDateLabel: endDateLabel,
                  applyButtonText: applyButtonText,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CustomDateRangePickerState extends State<CustomDateRangePicker> {
  late DateTime _currentMonth;
  DateTime? _startDate;
  DateTime? _endDate;
  DateTime? _tempStartDate;
  DateTime? _tempEndDate;

  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final DateFormat _dateFormat = DateFormat('dd-MM-yyyy');

  @override
  void initState() {
    super.initState();
    _startDate = widget.initialStartDate;
    _endDate = widget.initialEndDate;
    _tempStartDate = _startDate;
    _tempEndDate = _endDate;
    _currentMonth = DateTime.now();

    _updateTextFields();
  }

  void _updateTextFields() {
    _startDateController.text = _tempStartDate != null ? _dateFormat.format(_tempStartDate!) : '';
    _endDateController.text = _tempEndDate != null ? _dateFormat.format(_tempEndDate!) : '';
  }

  void _onDateTap(DateTime date) {
    setState(() {
      if (_tempStartDate == null || (_tempStartDate != null && _tempEndDate != null)) {
        // Start new selection
        _tempStartDate = date;
        _tempEndDate = null;
      } else if (_tempStartDate != null && _tempEndDate == null) {
        // Complete the range
        if (date.isBefore(_tempStartDate!)) {
          _tempEndDate = _tempStartDate;
          _tempStartDate = date;
        } else {
          _tempEndDate = date;
        }
      }
      _updateTextFields();
    });
  }

  void _onTextFieldChanged(String value, bool isStartDate) {
    try {
      DateTime? date = _dateFormat.parse(value);
      setState(() {
        if (isStartDate) {
          _tempStartDate = date;
        } else {
          _tempEndDate = date;
        }
      });
    } catch (e) {
      // Invalid date format, ignore
    }
  }

  void _previousMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
    });
  }

  bool _isDateInRange(DateTime date) {
    if (_tempStartDate == null || _tempEndDate == null) return false;
    return date.isAfter(_tempStartDate!.subtract(const Duration(days: 1))) && date.isBefore(_tempEndDate!.add(const Duration(days: 1)));
  }

  bool _isStartDate(DateTime date) {
    return _tempStartDate != null && date.year == _tempStartDate!.year && date.month == _tempStartDate!.month && date.day == _tempStartDate!.day;
  }

  bool _isEndDate(DateTime date) {
    return _tempEndDate != null && date.year == _tempEndDate!.year && date.month == _tempEndDate!.month && date.day == _tempEndDate!.day;
  }

  bool _isFirstInRow(int index) {
    return index % 7 == 0;
  }

  bool _isLastInRow(int index) {
    return index % 7 == 6;
  }

  void _applyDateRange() {
    _startDate = _tempStartDate;
    _endDate = _tempEndDate;
    widget.onDateRangeChanged(_startDate, _endDate);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      // height: 434,
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header with date inputs
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.startDateLabel,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _startDateController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'DD-MM-YYYY',
                          hintStyle: const TextStyle(color: Colors.white38),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Colors.white24),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Colors.white24),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: widget.primaryColor),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                        ),
                        onChanged: (value) => _onTextFieldChanged(value, true),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.endDateLabel,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _endDateController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'DD-MM-YYYY',
                          hintStyle: const TextStyle(color: Colors.white38),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Colors.white24),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Colors.white24),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: widget.primaryColor),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                        ),
                        onChanged: (value) => _onTextFieldChanged(value, false),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Calendar header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: _previousMonth,
                  icon: const Icon(Icons.chevron_left, color: Colors.white),
                ),
                Text(
                  DateFormat('MMMM yyyy').format(_currentMonth),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                IconButton(
                  onPressed: _nextMonth,
                  icon: const Icon(Icons.chevron_right, color: Colors.white),
                ),
              ],
            ),
          ),

          // Days of week header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa']
                  .map((day) => SizedBox(
                        width: 35,
                        child: Text(
                          day,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: widget.primaryColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ),

          // Calendar grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: _buildCalendarGrid(),
          ),

          // Apply button
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _applyDateRange,
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  widget.applyButtonText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarGrid() {
    final firstDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month, 1);
    final lastDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0);
    final firstDayWeekday = firstDayOfMonth.weekday % 7;

    List<Widget> dayWidgets = [];

    // empty cells for days before the first day of the month
    for (int i = 0; i < firstDayWeekday; i++) {
      final prevMonth = DateTime(_currentMonth.year, _currentMonth.month, 0);
      final day = prevMonth.day - firstDayWeekday + i + 1;
      dayWidgets.add(_buildDayCell(
        DateTime(prevMonth.year, prevMonth.month, day),
        isCurrentMonth: false,
        index: i,
      ));
    }

    // Add days of the current month
    for (int day = 1; day <= lastDayOfMonth.day; day++) {
      final date = DateTime(_currentMonth.year, _currentMonth.month, day);
      dayWidgets.add(_buildDayCell(
        date,
        isCurrentMonth: true,
        index: firstDayWeekday + day - 1,
      ));
    }

    // Add days from next month to fill the grid
    final remainingCells = 42 - dayWidgets.length;
    for (int day = 1; day <= remainingCells; day++) {
      final nextMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, day);
      dayWidgets.add(_buildDayCell(
        nextMonth,
        isCurrentMonth: false,
        index: dayWidgets.length,
      ));
    }

    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 7,
      children: dayWidgets,
    );
  }

/* 
  Widget _buildDayCell(DateTime date, {required bool isCurrentMonth, required int index}) {
    final isSelected = _isStartDate(date) || _isEndDate(date);
    final isInRange = _isDateInRange(date) && !isSelected;
    final isStart = _isStartDate(date);
    final isEnd = _isEndDate(date);
    final isFirstInRow = _isFirstInRow(index);
    final isLastInRow = _isLastInRow(index);
    
    return GestureDetector(
      onTap: isCurrentMonth ? () => _onDateTap(date) : null,
      child: Container(
        child: Stack(
          children: [
            // Continuous background bar for range
            if (isInRange)
              Positioned.fill(
                child: Container(
                  height: 1,
                  color: Colors.grey.withValues(alpha:0.3),
                ),
              ),
            
            // Background extensions for start/end dates
            if (isSelected && _tempStartDate != null && _tempEndDate != null && _tempStartDate != _tempEndDate)
              Positioned.fill(
                child: Row(
                  children: [
                    // Left extension from end date
                    if (isEnd && !isFirstInRow)
                      Expanded(
                        child: Container(
                          color: Colors.grey.withValues(alpha:0.3),
                        ),
                      )
                    else if (isEnd)
                      const Expanded(child: SizedBox()),
                    
                    // Center area - partial background for selected dates
                    Container(
                      width: 35,
                      height: double.infinity,
                      child: Row(
                        children: [
                          // Left half of circle area
                          if (isEnd && !isFirstInRow)
                            Expanded(
                              child: Container(
                                color: Colors.grey.withValues(alpha:0.3),
                              ),
                            )
                          else
                            const Expanded(child: SizedBox()),
                          // Right half of circle area  
                          if (isStart && !isLastInRow)
                            Expanded(
                              child: Container(
                                color: Colors.grey.withValues(alpha:0.3),
                              ),
                            )
                          else
                            const Expanded(child: SizedBox()),
                        ],
                      ),
                    ),
                    
                    // Right extension from start date
                    if (isStart && !isLastInRow)
                      Expanded(
                        child: Container(
                          color: Colors.grey.withValues(alpha:0.3),
                        ),
                      )
                    else if (isStart)
                      const Expanded(child: SizedBox()),
                  ],
                ),
              ),
            
            // Blue circles for start/end dates
            if (isSelected)
              Center(
                child: Container(
                  width: 35,
                  height: 35,
                  decoration: BoxDecoration(
                    color: widget.primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            
            // Date text
            Center(
              child: Text(
                '${date.day}',
                style: TextStyle(
                  color: isCurrentMonth 
                      ? (isSelected ? Colors.white : Colors.white70)
                      : Colors.white38,
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
 */
  Widget _buildDayCell(DateTime date, {required bool isCurrentMonth, required int index}) {
    final isSelected = _isStartDate(date) || _isEndDate(date);
    final isInRange = _isDateInRange(date) && !isSelected;
    final isStart = _isStartDate(date);
    final isEnd = _isEndDate(date);
    final isFirstInRow = _isFirstInRow(index);
    final isLastInRow = _isLastInRow(index);

    return GestureDetector(
      onTap: isCurrentMonth ? () => _onDateTap(date) : null,
      child: Stack(
        children: [
          // Continuous background bar for range - with reduced height
          if (isInRange)
            Center(
              child: Container(
                height: 34, // Reduced from full height to 20
                color: Colors.grey.withValues(alpha: 0.3),
              ),
            ),
      
          // Background extensions for start/end dates - with reduced height
          if (isSelected && _tempStartDate != null && _tempEndDate != null && _tempStartDate != _tempEndDate)
            Center(
              child: SizedBox(
                height: 34, // Reduced height to match the range bar
                child: Row(
                  children: [
                    // Left extension from end date
                    if (isEnd && !isFirstInRow)
                      Expanded(
                        child: Container(
                          color: Colors.grey.withValues(alpha: 0.3),
                        ),
                      )
                    else if (isEnd)
                      const Expanded(child: SizedBox()),
      
                    // Center area - partial background for selected dates
                    SizedBox(
                      width: 35,
                      child: Row(
                        children: [
                          // Left half of circle area
                          if (isEnd && !isFirstInRow)
                            Expanded(
                              child: Container(
                                color: Colors.grey.withValues(alpha: 0.3),
                              ),
                            )
                          else
                            const Expanded(child: SizedBox()),
                          // Right half of circle area
                          if (isStart && !isLastInRow)
                            Expanded(
                              child: Container(
                                color: Colors.grey.withValues(alpha: 0.3),
                              ),
                            )
                          else
                            const Expanded(child: SizedBox()),
                        ],
                      ),
                    ),
      
                    // Right extension from start date
                    if (isStart && !isLastInRow)
                      Expanded(
                        child: Container(
                          color: Colors.grey.withValues(alpha: 0.3),
                        ),
                      )
                    else if (isStart)
                      const Expanded(child: SizedBox()),
                  ],
                ),
              ),
            ),
      
          // Blue circles for start/end dates
          if (isSelected)
            Center(
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  color: widget.primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
      
          // Date text
          Center(
            child: Text(
              '${date.day}',
              style: TextStyle(
                color: isCurrentMonth ? (isSelected ? Colors.white : Colors.white70) : Colors.white38,
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }
}
