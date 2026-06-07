import 'package:data_flows_assessment/components/components.dart';
import 'package:flutter/material.dart';

class MallScreen extends StatelessWidget {
  const MallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F4F4),
      appBar: const SearchBarComponent(),
      body: SingleChildScrollView(
        // ← remove SafeArea
        child: Column(
          children: [
            const SizedBox(height: 23),
            _buildListView(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildListView() {
    return Padding(
      padding: const .symmetric(horizontal: 12),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,

        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.53,
        ),
        itemCount: 12,
        itemBuilder: (context, index) {
          return const ItemCard(isSale: true);
        },
      ),
    );
  }
}
