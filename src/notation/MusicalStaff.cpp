#include "MusicalStaff.hpp"

#include <QSGGeometryNode>

#include "nodes/StaffNode.hpp"

namespace pianolexia::notation
{

MusicalStaff::MusicalStaff(QQuickItem* parent)
    : QQuickItem{ parent }
{
    // I *do* want to have stuff in my MusicalStaff.
    setFlag(ItemHasContents);
}
void MusicalStaff::geometryChange(QRectF const& newGeometry, QRectF const& oldGeometry)
{
    // Difference in size of the widget?
    if (newGeometry.size() != oldGeometry.size()) {
        m_stateChange |= StateChange::Geometry;

        // Tell Qt that we need to update and redraw.
        update();
    }

    // Docs say it is necessary.
    QQuickItem::geometryChange(newGeometry, oldGeometry);
}

QSGNode* MusicalStaff::updatePaintNode(QSGNode* previousUpdateNode,
                                       [[maybe_unused]] UpdatePaintNodeData* data)
{
    auto* node = static_cast<StaffNode*>(previousUpdateNode);

    if (!node) {
        // No node before. First update is running!
        node = new StaffNode;

        m_stateChange |= StateChange::Geometry | StateChange::Appearance;
    }

    // Not a first update.
    if (m_stateChange) {
        node->apply(
            {
                .width = static_cast<float>(width()),
                .height = static_cast<float>(height()),
                .staffSpace = static_cast<float>(m_staffSpace),
                .linesColor = m_linesColor,
                .linesThickness = static_cast<float>(m_linesThickness),
            },
            m_stateChange);

        m_stateChange = {};
    }

    return node;
}

qreal MusicalStaff::staffSpace() const
{
    return m_staffSpace;
}

QColor MusicalStaff::linesColor() const
{
    return m_linesColor;
}

qreal MusicalStaff::linesThickness() const
{
    return m_linesThickness;
}

void MusicalStaff::setStaffSpace(qreal const staffSpace)
{
    if (staffSpace != m_staffSpace) {
        m_staffSpace = staffSpace;
        m_stateChange |= StateChange::Geometry;
        update();

        emit staffSpaceChanged(m_staffSpace);
    }
}

void MusicalStaff::setLinesColor(QColor const& color)
{
    if (color != m_linesColor) {
        m_linesColor = color;
        m_stateChange |= StateChange::Appearance;
        update();

        emit linesColorChanged(m_linesColor);
    }
}

void MusicalStaff::setLinesThickness(qreal const thickness)
{
    if (thickness != m_linesThickness) {
        m_linesThickness = thickness;
        m_stateChange |= StateChange::Geometry;
        update();

        emit linesThicknessChanged(m_linesThickness);
    }
}

}   // namespace pianolexia::notation