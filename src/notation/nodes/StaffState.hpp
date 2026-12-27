#pragma once

#include <QColor>
#include <QFlags>
#include <QFont>
#include <QPointF>
#include <QQuickWindow>
#include <span>

namespace pianolexia::notation
{

// Stuff used to communicate change in musical system.

// Types of changes in MusicalSystem. Loosely modeled after Dirty states of the QSG.
enum class StateChange : quint8 { Geometry = 0x1, Appearance = 0x2, Content = 0x4, Motion = 0x8 };
Q_DECLARE_FLAGS(StateChanges, StateChange)
Q_DECLARE_OPERATORS_FOR_FLAGS(StateChanges)

// Data used to ignite a single PWR facility. Or SymbolNode.
struct SymbolData {
    // Position logical in logical pixels.
    QPointF position;
    // Symbol code. Here's hoping I understand Unicode enough.
    char32_t symbolCode{ 0 };
    // Color of the symbol.
    QColor color;
    // Font of the symbol.
    QFont font{};

    // Just a regular, everyday, normal guy.
    bool operator==(SymbolData const&) const = default;
};

// A single Symbol in selected timeframe (time selection of data that MusicalSystem currently
// shows).
struct TimeframeSymbol {
    std::uint64_t handle{ 0 };
    SymbolData symbolData{};
};

// Data used to update MusicalSystem.
struct SystemData {
    QQuickWindow* window{ nullptr };
    float width{ 400 };
    float height{ 100 };
    float devicePixelRatio{ 1.0f };
    float staffSpace{ 30 };
    QColor linesColor{ Qt::white };
    float linesThickness{ 2 };
    std::span<TimeframeSymbol const> timeframeSymbols;
};

}   // namespace pianolexia::notation