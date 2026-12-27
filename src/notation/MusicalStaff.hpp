#pragma once

#include <QColor>
#include <QQuickItem>

#include "nodes/StaffState.hpp"

namespace pianolexia::notation
{

// Musical staff to be used under QML.

class MusicalStaff : public QQuickItem
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(MusicalStaff)
    QML_ELEMENT
    // Space between lines of the staff. In logical pixels.
    Q_PROPERTY(qreal staffSpace READ staffSpace WRITE setStaffSpace NOTIFY staffSpaceChanged)
    // Color of the staff lines.
    Q_PROPERTY(QColor linesColor READ linesColor WRITE setLinesColor NOTIFY linesColorChanged)
    // Thickness of the staff lines. In logical pixels.
    Q_PROPERTY(qreal linesThickness READ linesThickness WRITE setLinesThickness NOTIFY
                   linesThicknessChanged)

public:
    explicit MusicalStaff(QQuickItem* parent = nullptr);

protected:
    // QQuickItem interface --->

    void geometryChange(QRectF const& newGeometry, QRectF const& oldGeometry) override;

    // Warning me: this is called from the rendering thread.
    QSGNode* updatePaintNode(QSGNode* previousUpdateNode, UpdatePaintNodeData* data) override;

    // QQuickItem interface <---

    // Q_PROPERTY getters --->

    qreal staffSpace() const;
    QColor linesColor() const;
    qreal linesThickness() const;

    // Q_PROPERTY getters <---

    // Q_PROPERTY setters --->

    void setStaffSpace(qreal staffSpace);
    void setLinesColor(QColor const& color);
    void setLinesThickness(qreal thickness);

    // Q_PROPERTY setters <---

signals:
    // Q_PROPERTY signals --->

    void staffSpaceChanged(qreal staffSpace);
    void linesColorChanged(QColor linesColor);
    void linesThicknessChanged(qreal linesThickness);

    // Q_PROPERTY signals <---

private:
    StateChanges m_stateChange{};

    // Q_PROPERTY members --->

    qreal m_staffSpace{ 30 };
    QColor m_linesColor{ Qt::white };
    qreal m_linesThickness{ 2 };

    // Q_PROPERTY members <---
};

}   // namespace pianolexia::notation
