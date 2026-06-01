import 'package:flutter/material.dart';
import 'package:glazely/constants/app_colors.dart';

class OrderCard extends StatefulWidget {
  final String imgpath;
  final String productName;
  final double productPrice;
  final VoidCallback onDelete;
  final int initialQuantity;
  final Function(int) onQuantityChanged;

  const OrderCard({
    super.key,
    required this.imgpath,
    required this.productName,
    required this.productPrice,
    required this.onDelete,
    required this.onQuantityChanged,
    required this.initialQuantity,
  });

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  late int counter;

  @override
  void initState() {
    super.initState();
    counter = widget.initialQuantity;
  }

  void increment() {
    setState(() {
      counter++;
    });
    widget.onQuantityChanged(counter);
  }

  void decrement() {
    if (counter > 1) {
      setState(() {
        counter--;
      });
      widget.onQuantityChanged(counter);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Container(
        height: 150,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            //image part
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                widget.imgpath,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 20),

            /// DETAILS
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// TITLE and DELETE
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.productName,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.blackText,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: widget.onDelete,
                        icon: Icon(
                          Icons.delete_outline_outlined,
                          color: AppColors.greyText,
                        ),
                      ),
                    ],
                  ),

                  /// PRICE and COUNTER
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$ ${(widget.productPrice * counter).toStringAsFixed(2)}",
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      /// COUNTER
                      Container(
                        width: 120,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          color: AppColors.filterBG,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            IconButton(
                              onPressed: decrement,
                              icon: Icon(
                                Icons.remove,
                                color: AppColors.blackText,
                              ),
                            ),
                            Text(
                              "$counter",
                              style: TextStyle(
                                color: AppColors.blackText,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            IconButton(
                              onPressed: increment,
                              icon: Icon(Icons.add, color: AppColors.blackText),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
