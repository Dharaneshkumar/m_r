import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/booking.dart';

class BookingNotifier extends StateNotifier<List<Booking>> {
  BookingNotifier() : super([]);

  void addBooking(Booking booking) {
    state = [...state, booking];
  }

  List<Booking> getUserBookings(String userId) {
    return state.where((booking) => booking.id.contains(userId)).toList();
  }

  Booking? getLatestBooking() {
    if (state.isEmpty) return null;
    return state.last;
  }
}

final bookingProvider = StateNotifierProvider<BookingNotifier, List<Booking>>((ref) {
  return BookingNotifier();
});
