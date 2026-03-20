import 'package:flutter/material.dart';
import 'package:orderflow/order/model/order_model.dart';
import 'package:orderflow/order/model/table_model.dart';

class PreviewScreen extends StatefulWidget {
  const PreviewScreen({super.key, required this.table, required this.orders});

  final TableModel table;
  final List<OrderModel> orders;

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          // User pressed back button, show confirmation dialog
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Cancel Order?'),
              content: Text('Are you sure you want to cancel this order?'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Close the dialog
                  },
                  child: Text('No'),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Close the dialog
                    Navigator.pop(context); // Go back to previous screen
                  },
                  child: Text('Yes'),
                ),
              ],
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Preview Order'),
          actions: [
            IconButton(
              onPressed: () async {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Order submitted successfully!")),
                );
                await Future.delayed(Duration(seconds: 2));
                Navigator.popUntil(context, (route) => route.isFirst);
              },

              icon: Icon(Icons.done),
            ),
          ],
        ),
        body: Column(
          children: [
            Text('Table: ${widget.table.name}', style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            Text(
              "Ordered Items",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: widget.orders.length,
                itemBuilder: (context, index) {
                  final order = widget.orders[index];
                  return ListTile(
                    title: Text(order.name),
                    subtitle: Text('Quantity: ${order.quantity}'),
                    trailing: Text(
                      'Total: \$${order.total.toStringAsFixed(2)}',
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
