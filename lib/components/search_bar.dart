import 'package:data_flows_assessment/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class SearchBarComponent extends StatelessWidget
    implements PreferredSizeWidget {
  const SearchBarComponent({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(100);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xffF4F4F4),
          border: Border(
            bottom: BorderSide(color: Color(0xffE0E0E0), width: 0.5),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              spreadRadius: -4,
              offset: Offset(0, 4),
            ),
          ],
        ),
        padding: const .symmetric(horizontal: 16, vertical: 16),
        child: Container(
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          alignment: .center,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              border: InputBorder.none,
              contentPadding: const .symmetric(
                vertical: 10,
              ), // ✅ vertical centering
              prefixIcon: Padding(
                padding: const .symmetric(horizontal: 12),
                child: Assets.iconSearch.image(height: 18, width: 18),
              ),
              suffixIcon: Padding(
                padding: const .symmetric(horizontal: 12),
                child: Assets.iconFilter.image(height: 18, width: 18),
              ),
              prefixIconConstraints: const BoxConstraints(
                minWidth: 42,
                minHeight: 42,
              ),
              suffixIconConstraints: const BoxConstraints(
                minWidth: 42,
                minHeight: 42,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
