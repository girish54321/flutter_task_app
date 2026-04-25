part of 'stock_data_bloc.dart';

sealed class StockDataEvent {}

final class OnDataSaved extends StockDataEvent {}

final class OnOrderChanged extends StockDataEvent {
  final int oldIndex;
  final int newIndex;

  OnOrderChanged({required this.oldIndex, required this.newIndex});
}
