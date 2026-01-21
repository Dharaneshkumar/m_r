class Booking {
  final String id;
  final String carId;
  final String carName;
  final String carBrand;
  final String userName;
  final String userEmail;
  final String userPhone;
  final DateTime startDate;
  final DateTime endDate;
  final String pickupLocation;
  final String dropoffLocation;
  final double totalPrice;
  final DateTime bookingDate;
  final String status;

  Booking({
    required this.id,
    required this.carId,
    required this.carName,
    required this.carBrand,
    required this.userName,
    required this.userEmail,
    required this.userPhone,
    required this.startDate,
    required this.endDate,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.totalPrice,
    required this.bookingDate,
    this.status = 'Confirmed',
  });

  int get numberOfDays {
    return endDate.difference(startDate).inDays + 1;
  }

  String get formattedStartDate {
    return '${startDate.day}/${startDate.month}/${startDate.year}';
  }

  String get formattedEndDate {
    return '${endDate.day}/${endDate.month}/${endDate.year}';
  }

  String get formattedBookingDate {
    return '${bookingDate.day}/${bookingDate.month}/${bookingDate.year}';
  }
}
