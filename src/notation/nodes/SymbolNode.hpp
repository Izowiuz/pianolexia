#pragma once

#include <QSGTextNode>
#include <QSGTransformNode>

#include "StaffState.hpp"

class QQuickWindow;

namespace pianolexia::notation
{

// A single "symbol" on a musical system.

class SymbolNode : public QSGTransformNode
{
public:
    explicit SymbolNode(QQuickWindow const* window);

    // Updates SymbolNode according to the specified parameters.
    // No StateChanges flags checks. I redraw it as is.
    void apply(SymbolData const& parameters);

private:
    // TextNode of this SymbolNode.
    QSGTextNode* m_textNode{ nullptr };
};

}   // namespace pianolexia::notation
