import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/presentation/widgets/osm_workspace_map.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('OsmWorkspaceMap renders price markers and triggers selection', (
    tester,
  ) async {
    WorkspaceSummary? selected;
    const workspace = WorkspaceSummary(
      id: 92,
      name: 'Da Nang Tech Hub',
      latitude: 16.0544,
      longitude: 108.2022,
      pricePerHour: 45000,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 400,
            height: 400,
            child: OsmWorkspaceMap(
              workspaces: const [workspace],
              onSelectWorkspace: (ws) => selected = ws,
            ),
          ),
        ),
      ),
    );

    expect(find.text('© OpenStreetMap'), findsOneWidget);
    expect(find.text('45k'), findsOneWidget);

    await tester.tap(find.text('45k'));
    expect(selected?.id, 92);
  });
}
