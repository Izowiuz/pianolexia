pragma Singleton

import QtQuick

// Object representing mouse / pointer / finger tracking position of
// global, "highlighting light" and a hangle to the scene-bound LightField
// (hopefully setup in top-level ApplicationWindow).

QtObject {
    // Position of the global light in application window.
    property point position

    // Global handle to the LightField internal object.
    // Used every LightReceiver uses it to sample LightField texture directly.
    property LightField lightField
}

