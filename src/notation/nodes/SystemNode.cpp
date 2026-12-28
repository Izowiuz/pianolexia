#include "SystemNode.hpp"

#include <QSGTransformNode>
#include <cassert>

#include "StaffNode.hpp"
#include "SymbolNode.hpp"

namespace pianolexia::notation
{

SystemNode::SystemNode()
    : m_timelineNode{ new QSGTransformNode }
{
    // The commonests case.
    m_staffNodes.reserve(2);

    appendChildNode(m_timelineNode);
}

void SystemNode::apply(SystemData const& parameters, StateChanges const stateChanges)
{
    // Update staff nodes.
    for (auto* staff : m_staffNodes) {
        staff->apply(parameters, stateChanges);
    }

    // Update symbols.
    if (stateChanges.testFlag(StateChange::Content)) {
        // Prepare temporary "in-processing" map of symbols.
        m_inFlightSymbols = std::move(m_liveSymbols);
        m_liveSymbols.clear();

        for (auto const& symbol : parameters.timeframeSymbols) {
            auto liveSymbol = m_inFlightSymbols.find(symbol.handle);

            if (liveSymbol != m_inFlightSymbols.end()) {
                // Hit. Let's see if Symbol is the same.
                if (liveSymbol->second.symbolData != symbol.symbolData) {
                    liveSymbol->second.nodeHandler->apply(symbol.symbolData);

                    // Update symbolData.
                    liveSymbol->second.symbolData = symbol.symbolData;
                }

                m_liveSymbols.insert(m_inFlightSymbols.extract(liveSymbol));
            } else {
                // No hit. I need to create new symbol and add it to processedSymbols.
                addSymbol(parameters.window, symbol.handle, symbol.symbolData);
            }
        }

        // What left in symbols map are the ones that need to be removed and deleted.
        for (auto const& val : m_inFlightSymbols | std::views::values) {
            m_timelineNode->removeChildNode(val.nodeHandler);
            delete val.nodeHandler;
        }

        m_inFlightSymbols.clear();
    }
}

void SystemNode::addStaff()
{
    auto* staff = new StaffNode(m_staffNodes.size());
    m_staffNodes.push_back(staff);

    insertChildNodeBefore(staff, m_timelineNode);
}

void SystemNode::addSymbol(QQuickWindow const* window,
                           std::uint64_t handle,
                           SymbolData const& parameters)
{
    assert(window != nullptr);

    auto* symbolNode = new SymbolNode{ window };
    symbolNode->apply(parameters);

    // Symbols are (generally) movable so timelineNode will get them.
    m_timelineNode->appendChildNode(symbolNode);

    // m_liveSymbols needs to be updated.
    m_liveSymbols.insert({ handle, Symbol{ .symbolData = parameters, .nodeHandler = symbolNode } });
}

}   // namespace pianolexia::notation
