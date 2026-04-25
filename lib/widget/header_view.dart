import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_app/bloc/stock_data_bloc.dart';
import 'package:flutter_task_app/modal/api_data_modal.dart';

class HeaderView extends StatelessWidget {
  final String header;
  final String exchange;
  final String value;
  final String change;
  const HeaderView({
    super.key,
    required this.header,
    required this.exchange,
    required this.value,
    required this.change,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  overflow: TextOverflow.ellipsis,
                  header,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
              Text(exchange, style: TextStyle(fontSize: 14)),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Text(value, style: TextStyle(fontSize: 15)),
              SizedBox(width: 8),
              Flexible(
                child: Text(
                  change,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
