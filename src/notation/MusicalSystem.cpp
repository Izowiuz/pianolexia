#include "MusicalSystem.hpp"

#include <QQuickWindow>
#include <QSGGeometryNode>

#include "nodes/StaffNode.hpp"
#include "nodes/SystemNode.hpp"

namespace pianolexia::notation
{

MusicalSystem::MusicalSystem(QQuickItem* parent)
    : QQuickItem{ parent }
{
    // I *do* want to have stuff in my MusicalSystem.
    setFlag(ItemHasContents);

    rebuildImplicitHeight();
}

void MusicalSystem::geometryChange(QRectF const& newGeometry, QRectF const& oldGeometry)
{
    // Difference in size of the widget?
    if (newGeometry.size() != oldGeometry.size()) {
        m_stateChange |= StateChange::Geometry;

        // Tell Qt that we want to polish.
        polish();
    }

    // Docs say it is necessary.
    QQuickItem::geometryChange(newGeometry, oldGeometry);
}

QSGNode* MusicalSystem::updatePaintNode(QSGNode* previousUpdateNode,
                                        [[maybe_unused]] UpdatePaintNodeData* data)
{
    auto* node = static_cast<SystemNode*>(previousUpdateNode);

    if (!node) {
        // No node before. First update is running!
        node = new SystemNode;

        // TODO: move it somewhere else
        node->addStaff();
        node->addStaff();

        m_stateChange |= StateChange::Geometry | StateChange::Appearance;
    }

    // Not a first update.
    if (m_stateChange) {
        // TODO: maybe move SystemData to a class member?
        node->apply({ .window = window(),
                      .width = static_cast<float>(width()),
                      .height = static_cast<float>(height()),
                      .devicePixelRatio = static_cast<float>(window()->effectiveDevicePixelRatio()),
                      .staffSpace = static_cast<float>(m_staffSpace),
                      .linesColor = m_linesColor,
                      .linesThickness = static_cast<float>(m_linesThickness),
                      .timeframeSymbols = m_timeframeSymbols },
                    m_stateChange);

        // Every change was consumed.
        m_stateChange = {};
    }

    return node;
}

void MusicalSystem::updatePolish()
{
    // TODO: debug only
    m_timeframeSymbols.clear();

    m_timeframeSymbols.emplace_back(
        TimeframeSymbol{ .handle = 1,
                         .symbolData = { .position = { 100, height() / 2 },
                                         .symbolCode = 0xE0A3,
                                         .color = "white",
                                         .font = m_font } });

    m_stateChange |= StateChange::Content;

    update();
}

qreal MusicalSystem::staffSpace() const
{
    return m_staffSpace;
}

QColor MusicalSystem::linesColor() const
{
    return m_linesColor;
}

qreal MusicalSystem::linesThickness() const
{
    return m_linesThickness;
}

QString MusicalSystem::fontFamily() const
{
    return m_fontFamily;
}

void MusicalSystem::setStaffSpace(qreal const staffSpace)
{
    if (staffSpace != m_staffSpace) {
        m_staffSpace = staffSpace;
        m_font = rebuildFont();
        rebuildImplicitHeight();

        m_stateChange |= StateChange::Geometry;
        polish();

        emit staffSpaceChanged(m_staffSpace);
    }
}

void MusicalSystem::setLinesColor(QColor const& color)
{
    if (color != m_linesColor) {
        m_linesColor = color;

        m_stateChange |= StateChange::Appearance;
        update();

        emit linesColorChanged(m_linesColor);
    }
}

void MusicalSystem::setLinesThickness(qreal const thickness)
{
    if (thickness != m_linesThickness) {
        m_linesThickness = thickness;
        rebuildImplicitHeight();

        m_stateChange |= StateChange::Geometry;
        update();

        emit linesThicknessChanged(m_linesThickness);
    }
}

void MusicalSystem::setFontFamily(QString const& fontFamily)
{
    if (fontFamily != m_fontFamily) {
        m_fontFamily = fontFamily;
        m_font = rebuildFont();

        m_stateChange |= StateChange::Appearance | StateChange::Geometry;
        polish();

        emit fontFamilyChanged(m_fontFamily);
    }
}

QFont MusicalSystem::rebuildFont() const
{
    QFont font{ m_fontFamily };
    font.setPixelSize(static_cast<int>(4 * m_staffSpace));

    return font;
}

void MusicalSystem::rebuildImplicitHeight()
{
    setImplicitHeight(2 * m_staffSpace + 2 * (4 * m_staffSpace) + 5 * m_staffSpace +
                      2 * m_staffSpace + 2 * (0.5 * std::max(1.0, std::round(m_linesThickness))));
}

}   // namespace pianolexia::notation