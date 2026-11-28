import 'package:flutter/material.dart';
import 'package:swift_bite/core/common/models/user_roles.dart';
import 'package:swift_bite/core/theme/app_palette.dart';

class RolePicker extends StatefulWidget {
  final ValueChanged<String> onRoleSelected;
  final String initialRole;

  const RolePicker({
    super.key,
    required this.onRoleSelected,
    this.initialRole = UserRoles.customer,
  });

  @override
  State<RolePicker> createState() => _RolePickerState();
}

class _RolePickerState extends State<RolePicker> {
  String? _selectedRole;

  static const _roles = [
    (role: UserRoles.customer, emoji: '🧑', label: 'Customer'),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: _roles.map((r) {
            final isSelected = _selectedRole == r.role;
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: GestureDetector(
                onTap: () {
                  setState(() => _selectedRole = r.role);
                  widget.onRoleSelected(r.role);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? palette.brandOrangeLight
                        : palette.surface2,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected ? palette.brandOrange : palette.border,
                      width: isSelected ? 1.5 : 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(r.emoji, style: const TextStyle(fontSize: 22)),
                      const SizedBox(width: 6),
                      Text(
                        r.label,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? palette.brandOrangeDark
                              : palette.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
