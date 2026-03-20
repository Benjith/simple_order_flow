import 'dart:async';

import 'package:flutter/material.dart';
import 'package:orderflow/order/model/order_model.dart';
import 'package:orderflow/order/model/product_model.dart';
import 'package:orderflow/order/model/table_model.dart';
import 'package:orderflow/order/screens/preview_screen.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  List<TableModel> tableData = [
    TableModel(id: 1, name: "Table 1"),
    TableModel(id: 2, name: "Table 2"),
    TableModel(id: 3, name: "Table 3"),
  ];

  List<ProductModel> productData = [
    ProductModel(id: '1', name: 'Burger', price: 5.00),
    ProductModel(id: '2', name: 'Pasta', price: 12.00),
    ProductModel(id: '3', name: 'Pizza', price: 7.00),
  ];

  TableModel? selectedTable;

  List<OrderModel> orders = [];

  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = resetTimer();
  }

  resetTimer() {
    _timer = Timer.periodic(Duration(minutes: 1), (timer) {
      //reset timer
      setState(() {
        if (mounted) {
          Navigator.pop(context);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.large(
        onPressed: () {
          if (selectedTable == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "Please select a table before submitting the order.",
                ),
              ),
            );
            return;
          }
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  PreviewScreen(table: selectedTable!, orders: orders),
            ),
          );
        },
        child: Text('Submit Order'),
      ),
      appBar: AppBar(title: const Text('Take Order')),
      body: GestureDetector(
        onPanUpdate: (details) {
          resetTimer();
        },
        onTap: () {
          //rest timer
          resetTimer();
        },

        child: Column(
          children: [
            Flexible(
              child: DropdownButton<TableModel>(
                value: selectedTable,
                items: tableData.map((TableModel e) {
                  return DropdownMenuItem(value: e, child: Text(e.name));
                }).toList(),
                onChanged: (e) {
                  resetTimer();
                  setState(() {
                    selectedTable = e;
                  });
                },
              ),
            ),
            Expanded(
              child: ListView(
                children: productData.map((ProductModel product) {
                  return ListTile(
                    isThreeLine: true,
                    onTap: () {
                      resetTimer();
                    },
                    leading: Icon(Icons.food_bank),
                    title: Text(product.name),
                    subtitle: Column(
                      children: [
                        Text(
                          'Delicious ${product.name} at \$${product.price.toStringAsFixed(2)}',
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                if (orders
                                    .map((OrderModel e) => e.name)
                                    .contains(product.name)) {
                                  //add qty
                                  setState(() {
                                    orders
                                        .firstWhere(
                                          (e) => e.name == product.name,
                                        )
                                        .quantity++;
                                  });
                                } else {
                                  setState(() {
                                    orders.add(
                                      OrderModel(
                                        name: product.name,
                                        price: product.price,
                                        quantity: 1,
                                      ),
                                    );
                                  });
                                }
                              },
                              icon: Icon(Icons.add),
                            ),
                            VerticalDivider(),
                            IconButton(
                              onPressed: () {
                                if (orders
                                    .map((OrderModel e) => e.name)
                                    .contains(product.name)) {
                                  //add
                                  setState(() {
                                    orders
                                        .firstWhere(
                                          (e) =>
                                              (e.name == product.name &&
                                              e.quantity > 0),
                                        )
                                        .quantity--;
                                  });
                                }
                              },
                              icon: Icon(Icons.remove),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: Text('\$${product.price.toStringAsFixed(2)}'),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  dispose() {
    super.dispose();
    _timer.cancel();
  }
}
