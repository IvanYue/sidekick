import 'package:flutter/material.dart';
import 'package:sidekick/src/design/colors.dart';
import 'package:sidekick/src/modules/common/utils/helpers.dart';

/// 「待更新」小字提示：远端 HEAD 领先本地安装时追加在版本元信息之后。
///
/// OHOS 分支列表与已安装版本列表共用，保证两个页面对同一版本的
/// 待更新读法完全一致；是否显示由调用方按 `updateAvailable` 判断，
/// 本组件只负责文案与样式。
class OhosUpdateHint extends StatelessWidget {
  /// 构造函数
  const OhosUpdateHint({super.key});

  @override
  Widget build(BuildContext context) {
    final c = SkColors.of(context);

    return Text(
      context.i18n('modules:ohos.updateAvailable'),
      style: Theme.of(context).textTheme.labelSmall?.copyWith(color: c.warn),
    );
  }
}
