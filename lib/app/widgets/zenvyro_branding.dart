import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Zenvyro Labs branding widget.
/// Used on the Splash screen and can be reused in dashboard footers.
/// Swap `assets/images/zenvyro_logo.svg` for the real logo asset when ready.
class ZenvyroBranding extends StatelessWidget {
  final double logoSize;
  final bool showPoweredByText;
  final Color? textColor;

  const ZenvyroBranding({
    super.key,
    this.logoSize = 72,
    this.showPoweredByText = true,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          'assets/images/zenvyro_logo.svg',
          width: logoSize,
          height: logoSize,
        ),
        if (showPoweredByText) ...[
          const SizedBox(height: 8),
          Text(
            'Powered by Zenvyro Labs',
            style: TextStyle(
              fontSize: 12,
              letterSpacing: 0.4,
              color: textColor ?? Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}

/// Compact footer variant for dashboard bottom bars.
class ZenvyroFooter extends StatelessWidget {
  const ZenvyroFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/images/zenvyro_logo.svg', width: 18, height: 18),
          const SizedBox(width: 6),
          Text(
            'Powered by Zenvyro Labs',
            style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }
}
