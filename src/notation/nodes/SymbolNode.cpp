#include "SymbolNode.hpp"

#include <cassert>

namespace pianolexia::notation
{

SymbolNode::SymbolNode(QQuickWindow const* window)
{
    assert(window != nullptr);

    // I cannot create TextNodes by hand, I need to do it via window hangle (atlasing maybe?).
    m_textNode = { window->createTextNode() };
    m_textNode->setRenderType(QSGTextNode::CurveRendering);

    appendChildNode(m_textNode);
}

void SymbolNode::apply(SymbolData const& parameters)
{
    // Clear what we got.
    m_textNode->clear();

    // Position via translation matrix.
    // The last thing I remember about matrices is that you should not trust Cypher.
    QMatrix4x4 identityMatrix;
    identityMatrix.translate(static_cast<float>(parameters.position.x()),
                             static_cast<float>(parameters.position.y()));
    setMatrix(identityMatrix);

    // Color.
    m_textNode->setColor(parameters.color);

    // Text itself.
    QTextLayout layout{ QString::fromUcs4(&parameters.symbolCode, 1), parameters.font };
    layout.beginLayout();
    QTextLine const line = layout.createLine();
    layout.endLayout();
    m_textNode->addTextLayout({ 0, -line.ascent() }, &layout);
}

}   // namespace pianolexia::notation
