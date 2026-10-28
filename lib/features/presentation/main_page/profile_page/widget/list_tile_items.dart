import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:food_ninja/core/utils/extension/extension.dart';

class ListTileItems extends StatelessWidget {
  final FaIconData? icon;
  final IconData? trailingIcon;
  final TextAlign? textAlign;
  final String title;
  final Color? iconColor, titleColor, backgroungColor;
  final void Function()? onTap;

  const ListTileItems({
    super.key,
    required this.title,
    this.iconColor,
    this.titleColor,
    this.onTap,
    this.textAlign,
    this.backgroungColor,
    this.icon,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(bottom: context.height * 0.008),
      decoration: BoxDecoration(
        color: backgroungColor ?? Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.kChangeTheme.primaryColorLight),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          onTap: onTap,
          contentPadding: EdgeInsetsDirectional.symmetric(
            horizontal: context.height * 0.010,
          ),
          splashColor: Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: 0.12),
          leading: icon != null
              ? FaIcon(icon, color: iconColor, size: 20)
              : null,
          title: Text(
            title,
            textAlign: textAlign,
            style: context.kTextTheme.titleMedium!.copyWith(
              color: titleColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          trailing: trailingIcon != null
              ? Icon(trailingIcon, color: iconColor, size: 20)
              : null,
        ),
      ),
    );
  }
}
