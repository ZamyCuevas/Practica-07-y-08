import 'package:flutter_riverpod/flutter_riverpod.dart';

final lastSearchProvider = NotifierProvider<LastSearchNotifier, String>(
	() => LastSearchNotifier(),
);

class LastSearchNotifier extends Notifier<String> {
	@override
	String build() => '';

	void setQuery(String q) => state = q;

	void clear() => state = '';
}

