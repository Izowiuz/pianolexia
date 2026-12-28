#pragma once

#include <QColor>
#include <QQuickItem>
#include <QString>
#include <vector>

#include "nodes/StaffState.hpp"

namespace pianolexia::notation
{

// Musical system to be used under QML.

// Here is how I understand how to operate on QSG (I hope!):
//  * I prepare "layout" changes in QQuickItem::updatePolish()
//  * I tell Qt that "layout" can be updated by calling QQuickItem::polish()
//  * I prepare QSG node graph in QQuickItem::updatePaintNode()
//  * I tell Qt that note graph should be updated by calling QQuickItem::update()
//  * So help me God if this won't work I'm rewriting in COBOL

class MusicalSystem : public QQuickItem
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(MusicalSystem)
    QML_ELEMENT
    // Space between lines of the staff. In logical pixels.
    Q_PROPERTY(qreal staffSpace READ staffSpace WRITE setStaffSpace NOTIFY staffSpaceChanged)
    // Color of the staff lines.
    Q_PROPERTY(QColor linesColor READ linesColor WRITE setLinesColor NOTIFY linesColorChanged)
    // Thickness of the staff lines. In logical pixels.
    Q_PROPERTY(qreal linesThickness READ linesThickness WRITE setLinesThickness NOTIFY
                   linesThicknessChanged)
    // Family of the font used to display musical glyphs.
    Q_PROPERTY(QString fontFamily READ fontFamily WRITE setFontFamily NOTIFY fontFamilyChanged)

public:
    explicit MusicalSystem(QQuickItem* parent = nullptr);

protected:
    // QQuickItem interface --->

    void geometryChange(QRectF const& newGeometry, QRectF const& oldGeometry) override;

    // Warning me: this is called from the *rendering thread*.
    QSGNode* updatePaintNode(QSGNode* previousUpdateNode, UpdatePaintNodeData* data) override;

    // Warning me: this is called from the *GUI thread*.
    void updatePolish() override;

    // QQuickItem interface <---

    // Q_PROPERTY getters --->

    qreal staffSpace() const;
    QColor linesColor() const;
    qreal linesThickness() const;
    QString fontFamily() const;

    // Q_PROPERTY getters <---

    // Q_PROPERTY setters --->

    void setStaffSpace(qreal staffSpace);
    void setLinesColor(QColor const& color);
    void setLinesThickness(qreal thickness);
    void setFontFamily(QString const& fontFamily);

    // Q_PROPERTY setters <---

signals:
    // Q_PROPERTY signals --->

    void staffSpaceChanged(qreal staffSpace);
    void linesColorChanged(QColor linesColor);
    void linesThicknessChanged(qreal linesThickness);
    void fontFamilyChanged(QString const& fontFamily);

    // Q_PROPERTY signals <---

private:
    // Changed states of the staff.
    StateChanges m_stateChange{};

    // Q_PROPERTY members --->

    qreal m_staffSpace{ 30 };
    QColor m_linesColor{ Qt::white };
    qreal m_linesThickness{ 2 };
    QString m_fontFamily{};
    QFont m_font{};

    // Q_PROPERTY members <---

    // Symbols in selected timeframe (time selection of data that MusicalSystem currently
    // shows).
    std::vector<TimeframeSymbol> m_timeframeSymbols{};

    // Makes sure that font is correct after any changes of related Q_PROPERTY.
    QFont rebuildFont() const;

    // Makes sure that implicit height of MusicalSystem is correct.
    void rebuildImplicitHeight();
};

}   // namespace pianolexia::notation
