import 'package:ai_humanizer/utils/app_icons.dart';
import 'package:ai_humanizer/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sizer/sizer.dart';

class CustomToolCard extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final String image;
  const CustomToolCard({
    super.key,
    required this.title,
    required this.onTap,
    required this.image
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 17.w,
        margin: EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image:  DecorationImage(
            image: AssetImage(image), //  apni image
            fit: BoxFit.cover,
            opacity: 0.2, // halka subtle effect
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Title
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            // Arrow Button
            Container(
              height: 30,
              width: 30,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: const Icon(
                Icons.arrow_forward_rounded,
                color: Colors.black87,
                size: 18,
              ),
            ),


          ],
        ),
      ),
    );
  }
}


class HistoryCard extends StatelessWidget {
  final String title;
  final String description;
  final String date;
  final VoidCallback onCopy;
  final VoidCallback onDelete;
  final String dotColor;
  const HistoryCard({
    super.key,
    required this.dotColor,
    required this.title,
    required this.description,
    required this.date,
    required this.onCopy,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric( vertical: 6),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row
          Row(
            children: [
              // Red Dot
              Container(
                width: 10,
                height: 10,
                decoration:  BoxDecoration(
                  color: Color(int.parse(dotColor)),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),

              // Title
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
              ),

              // Date
              Text(
                date,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Description
          Text(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),

          const SizedBox(height: 10),

          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: onCopy,
                icon:  SvgPicture.asset(AppIcons.copyIcon),
                color: Colors.grey.shade700,
              ),
              IconButton(
                onPressed: onDelete,
                icon: SvgPicture.asset(AppIcons.deleteIcon),
                color: Colors.grey.shade700,
              ),
            ],
          ),
        ],
      ),
    );
  }
}