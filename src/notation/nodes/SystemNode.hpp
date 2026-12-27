#pragma once

#include <QQuickWindow>
#include <QSGNode>
#include <unordered_map>
#include <vector>

#include "StaffState.hpp"
#include "SymbolNode.hpp"

namespace pianolexia::notation
{

class StaffNode;

// Top level QSG node of the musical system.

// Helper struct describing created SymbolNode
struct Symbol {
    SymbolData symbolData{};
    SymbolNode* nodeHandler{ nullptr };
};

class SystemNode : public QSGNode
{
public:
    SystemNode();

    // Updates SystemNode according to the specified parameters.
    void apply(SystemData const& parameters, StateChanges stateChanges);

    // Adds Staff to this SystemNode.
    void addStaff();

    // Adds Symbol to this SystemNode.
    void addSymbol(QQuickWindow const* window, std::uint64_t handle, SymbolData const& parameters);

private:
    // Staff nodes of this System.
    std::vector<StaffNode*> m_staffNodes;

    // Timeline of the staff (all the moving parts, yo).
    QSGTransformNode* m_timelineNode{ nullptr };

    // Current, live symbols.
    std::unordered_map<quint64, Symbol> m_liveSymbols;

    // `Temporary` map for symbols processed in current apply() cycle.
    std::unordered_map<quint64, Symbol> m_inFlightSymbols;
};

}   // namespace pianolexia::notation
