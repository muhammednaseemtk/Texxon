import 'package:flutter/material.dart';
import 'package:taxxon/core/constants/app_colors.dart';
import 'package:taxxon/view/home/widget/actionbutton.dart';
import 'package:taxxon/view/home/widget/common_app_bar.dart';
import 'package:taxxon/view/home/widget/report_header.dart';
import 'package:taxxon/view/home/widget/vat_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonAppBar(title: 'Syfton Innovations'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ReportHeader(title: "3rd Quarter 2025"),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        VatCard(
                          title: "Input VAT",
                          amount: "AED 4000",
                          sub: "Total purchase\nAED 505000",
                          color: Color(0xFFE57373),
                        ),
                        SizedBox(width: 8),
                        VatCard(
                          title: "Output VAT",
                          amount: "AED 10000",
                          sub: "Total sales\nAED 625000",
                          color: Color(0xFF81C784),
                        ),
                        SizedBox(width: 8),
                        VatCard(
                          title: "VAT Payable",
                          amount: "AED 6000",
                          sub: "Due On\n28-08-2025",
                          color: Color(0xFF64B5F6),
                        ),
                      ],
                    ),
                  ),

                   SizedBox(height: 15),

                  Row(
                    children: [
                      ActionButton(
                        label: "Purchase\nExpense",
                        color: const Color(0xFFC94C4C),
                      ),
                      const SizedBox(width: 12),
                      ActionButton(
                        label: "Sales",
                        color: const Color(0xFF4CAF50),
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