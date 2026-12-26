#pragma once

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
    // Space between lines of the staff.
    Q_PROPERTY(qreal staffSpace READ staffSpace WRITE setStaffSpace NOTIFY staffSpaceChanged)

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

    // Q_PROPERTY getters <---

    // Q_PROPERTY setters --->

    void setStaffSpace(qreal staffSpace);

    // Q_PROPERTY setters <---

signals:
    // Q_PROPERTY signals --->

    void staffSpaceChanged(qreal staffSpace);

    // Q_PROPERTY signals <---

private:
    StateChanges m_stateChange{};

    // Q_PROPERTY members --->

    qreal m_staffSpace{ 30 };

    // Q_PROPERTY members <---
};

}   // namespace pianolexia::notation
