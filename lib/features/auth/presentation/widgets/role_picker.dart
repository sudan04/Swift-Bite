import 'package:flutter/material.dart';
import 'package:swift_bite/core/common/entities/user_roles.dart';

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
    (role: UserRoles.restaurant, emoji: '🍴', label: 'Restaurant'),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
                    color: isSelected ? const Color(0xFFFFF3E9) : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFFFF7A1E)
                          : Colors.grey.shade300,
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
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? const Color(0xFFFF7A1E)
                              : Colors.grey.shade700,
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
