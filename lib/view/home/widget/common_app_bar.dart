import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taxxon/controller/auth_controller.dart';
import 'package:taxxon/core/constants/app_colors.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onDropdownTap;

  const CommonAppBar({
    super.key,
    required this.title,
    this.onDropdownTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: preferredSize.height,
      color: const Color(0xFF0D5C8B),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SafeArea(
        bottom: false, 
        child: SizedBox(
          height: 50, 
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: onDropdownTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6, 
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: AppColors.grey),
                  ),
                  child: Row(
                    children: [
                      Text(
                        title,
                        style:  TextStyle(
                          color: AppColors.white,
                          fontSize: 13, 
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                       SizedBox(width: 6),
                       Icon(
                        Icons.keyboard_arrow_down,
                        color: AppColors.white,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),

              IconButton(
                onPressed: () {
                  // Show a confirmation dialog before logging out
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Logout"),
                      content: const Text("Are you sure you want to logout?"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context); // Close dialog
                            // Call the logout logic
                            Provider.of<AuthController>(context, listen: false).logout(context);
                          },
                          child: const Text("Logout", style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    ),
                  );
                },
                icon: Icon(Icons.logout_outlined, color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(105); 
}