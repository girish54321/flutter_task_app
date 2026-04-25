import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_app/modal/api_data_modal.dart';

part 'stock_data_event.dart';

Future<ApiDataModal> readJson() async {
  final String response = await rootBundle.loadString('json/api_data.json');
  final data = json.decode(response);
  return ApiDataModal.fromJson(data);
}

class StockDataBloc extends Bloc<StockDataEvent, ApiDataModal> {
  StockDataBloc() : super(ApiDataModal(indices: [], watchlists: [])) {
    on<OnDataSaved>((event, emit) async {
      try {
        final data = await readJson();
        emit(data);
      } catch (e) {
        print('Error: $e');
      }
    });

    on<OnOrderChanged>((event, emit) {
      final currentState = state;
      if (currentState.watchlists != null &&
          currentState.watchlists!.isNotEmpty) {
        final instruments = List.from(
          currentState.watchlists![0]!.instruments!,
        );
        final item = instruments.removeAt(event.oldIndex);
        instruments.insert(event.newIndex, item);

        final updatedWatchlist = ApiDataModalWatchlists.fromJson({
          ...currentState.watchlists![0]!.toJson(),
          'instruments': instruments
              .map((instrument) => instrument.toJson())
              .toList(),
        });

        emit(
          ApiDataModal(
            indices: currentState.indices,
            watchlists: [updatedWatchlist],
          ),
        );
      }
    });
  }
}
