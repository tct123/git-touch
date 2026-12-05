import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:git_touch/utils/utils.dart';

class LinkWidget extends StatelessWidget {
  const LinkWidget({
    required this.child,
    this.url,
    this.onTap,
  });
  final Widget child;
  final String? url;
  final Function? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget w = CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () async {
        if (onTap != null) onTap!();
        if (url != null) context.pushUrl(url!);
      }, minimumSize: Size(0, 0),
      child: child,
    );
    return w;
  }
}
