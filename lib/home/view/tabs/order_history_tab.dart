import 'package:flutter/material.dart';
import 'package:glazely/constants/routes.dart';
import 'package:glazely/home/view/tabs/empty_tab.dart';

class OrderHistoryTab extends StatelessWidget {
  const OrderHistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyTab(title: "No Orders Yet", textData: "Your sweet journey starts with your first order! Explore our boutique selection of hand-glazed treats.", buttonText: "Start Shopping", buttonOnTap: (){
      Navigator.pushReplacementNamed(context, Routes.products);
    });
  }
}