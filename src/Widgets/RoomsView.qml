pragma ComponentBehavior: Bound
import Quickshell
import QtQuick
import qs.Common
import qs.Widgets
import qs.DCommon.Widgets

Item {
    id: root
    property int popoutHeight: 500
    property var rooms: []
    property var expandedEntityIds: new Set()
    property var setEntityExpanded: null

    signal roomSelected(string roomId)

    DListView {
        id: roomsList
        width: parent.width
        height: root.popoutHeight - 46 - Theme.spacingM * 2
        spacing: Theme.spacingM

        model: ScriptModel {
            values: root.rooms
            objectProp: "entityId"
        }

        Component.onCompleted: {
            console.info(`${HueService.pluginId}: ListView completed with ${root.rooms.length} rooms.`);
        }

        delegate: Entity {
            expandedEntityIds: root.expandedEntityIds
            setEntityExpanded: root.setEntityExpanded

            onViewLightsClicked: roomId => {
                root.roomSelected(roomId);
            }
        }
    }
}
