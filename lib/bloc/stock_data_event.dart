part of 'stock_data_bloc.dart';

sealed class StockDataEvent {}

final class OnDataSaved extends StockDataEvent {}

final class CounterDecremented extends StockDataEvent {}
