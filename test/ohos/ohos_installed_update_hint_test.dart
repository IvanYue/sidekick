import 'package:flutter_test/flutter_test.dart';
import 'package:sidekick/src/modules/common/dto/version.dto.dart';
import 'package:sidekick/src/modules/fvm/components/fvm_release_list_item.dart';

import '../helpers/app.dart';

/// The hint is fed by the page-level provider; the item itself only renders
/// it, so a bare OHOS DTO without cache metadata is enough here.
VersionDto _ohosRelease() => VersionDto(
      name: 'oh-3.44.9-release',
      release: null,
      cache: null,
      needSetup: false,
      isGlobal: false,
      isOhosSdk: true,
    );

void main() {
  testWidgets('shows the update hint when the remote head is ahead',
      (tester) async {
    await pumpTestApp(
      tester,
      FvmReleaseListItem(
        _ohosRelease(),
        ohosUpdateAvailable: true,
      ),
    );
    await settle(tester);

    expect(find.text('Update available'), findsOneWidget);
  });

  testWidgets('hides the update hint when the install is up to date',
      (tester) async {
    await pumpTestApp(
      tester,
      FvmReleaseListItem(
        _ohosRelease(),
        ohosUpdateAvailable: false,
      ),
    );
    await settle(tester);

    expect(find.text('Update available'), findsNothing);
  });

  testWidgets('hides the update hint when branch state is not ready',
      (tester) async {
    await pumpTestApp(
      tester,
      FvmReleaseListItem(
        _ohosRelease(),
        ohosUpdateAvailable: null,
      ),
    );
    await settle(tester);

    expect(find.text('Update available'), findsNothing);
  });
}
