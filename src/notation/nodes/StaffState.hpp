#pragma once

#include <QColor>
#include <QFlags>

namespace pianolexia::notation
{

// Stuff used to communicate change in musical staff.

enum class StateChange : quint8 { Geometry = 0x1, Appearance = 0x2, Content = 0x4, Motion = 0x8 };
Q_DECLARE_FLAGS(StateChanges, StateChange)
Q_DECLARE_OPERATORS_FOR_FLAGS(StateChanges)

struct StaffParameters {
    float width{ 400 };
    float height{ 100 };
    float staffSpace{ 30 };
    QColor linesColor{ Qt::white };
    float linesThickness{ 2 };
};

}   // namespace pianolexia::notation