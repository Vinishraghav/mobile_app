/// BookingSlot model for mentor session booking
class BookingSlot {
  final DateTime date;
  final String time;
  final bool isAvailable;
  final bool isSelected;

  BookingSlot({
    required this.date,
    required this.time,
    required this.isAvailable,
    this.isSelected = false,
  });

  BookingSlot copyWith({
    DateTime? date,
    String? time,
    bool? isAvailable,
    bool? isSelected,
  }) {
    return BookingSlot(
      date: date ?? this.date,
      time: time ?? this.time,
      isAvailable: isAvailable ?? this.isAvailable,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

/// Helper function to calculate booking price
int calculatePrice(int duration, int hourlyRate) {
  if (duration == 30) return (hourlyRate * 0.5).round();
  if (duration == 60) return hourlyRate;
  if (duration == 120) return hourlyRate * 2;
  return hourlyRate;
}
