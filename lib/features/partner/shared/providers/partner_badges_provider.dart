import 'package:flutter_riverpod/flutter_riverpod.dart';

// Simple badge/count providers via Notifier. In real app, back these with repositories/API.

class PendingVerificationsCount extends Notifier<int> {
	@override
	int build() => 3;
	void set(int value) => state = value;
	void increment([int delta = 1]) => state += delta;
}

class PackageDraftsCount extends Notifier<int> {
	@override
	int build() => 2;
	void set(int value) => state = value;
	void increment([int delta = 1]) => state += delta;
}

class BookingRequestsCount extends Notifier<int> {
	@override
	int build() => 0;
	void set(int value) => state = value;
	void increment([int delta = 1]) => state += delta;
}

final pendingVerificationsCountProvider =
		NotifierProvider<PendingVerificationsCount, int>(PendingVerificationsCount.new);

final packageDraftsCountProvider =
		NotifierProvider<PackageDraftsCount, int>(PackageDraftsCount.new);

final bookingRequestsCountProvider =
		NotifierProvider<BookingRequestsCount, int>(BookingRequestsCount.new);
