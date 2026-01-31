import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruiteforest/common/theme/colors/colors.dart';
import 'package:fruiteforest/feature/store/bloc/store_bloc.dart';
import 'package:fruiteforest/feature/store/model/store_items_model.dart';

class StoreItemCard extends StatelessWidget {
  final StoreItem item;

  const StoreItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width - 50;
    const height = 100.0;
    return GestureDetector(
      onTap: () {
        context.read<StoreBloc>().add(CheckShippingAddress(item.id));
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          /// Shadow
          Positioned(
            top: -3,
            left: 3,
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),

          /// Front container
          Container(
            width: width,
            height: height,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            decoration: BoxDecoration(
              color: AppColors.backgroundColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.black, width: 2),
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: _buildItemImage(),
                  ),
                ),

                const SizedBox(width: 16),

                // Item info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name.isNotEmpty
                            ? item.name[0].toUpperCase() +
                                  item.name.substring(1)
                            : item.name,
                        style: Theme.of(context).textTheme.displayMedium,
                      ),

                      const SizedBox(height: 4),
                      Text(
                        '${item.points} points',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),
                ),

                // Arrow icon
                const Icon(
                  Icons.arrow_forward,
                  color: AppColors.black,
                  size: 35,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemImage() {
    final isCart = item.name.toLowerCase().contains('cart');

    return Image.asset(
      isCart ? 'assets/images/cart_image.png' : 'assets/images/tree_image.png',
      fit: BoxFit.cover,
    );
  }
}
