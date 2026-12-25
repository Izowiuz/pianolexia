#pragma once

#include <QAbstractListModel>
#include <QList>
#include <QtQml/qqmlregistration.h>

#include "Notification.hpp"

namespace pianolexia::notification
{

class NotificationsModel final : public QAbstractListModel
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(NotificationsModel)
    QML_ELEMENT
    QML_UNCREATABLE("Owned by Pianolexia C++ side")
    Q_PROPERTY(int unseenCount READ unseenCount NOTIFY unseenCountChanged)

public:
    enum Role { MessageRole = Qt::UserRole + 1, SeverityRole, TimestampRole, SeenRole };
    Q_ENUM(Role)

    using QAbstractListModel::QAbstractListModel;

    ~NotificationsModel() override = default;

    // QAbstractListModel interface --->

    int rowCount(QModelIndex const& parent = {}) const override;
    QVariant data(QModelIndex const& index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    // QAbstractListModel interface <---

    // Q_PROPERTY getters --->

    int unseenCount() const;

    // Q_PROPERTY getters <---

    // Prepends a single notification to the model.
    void prepend(Notification const& notification);

    // Prepends a single notification to the model, QML version.
    Q_INVOKABLE void prepend(Severity severity, QString const& text);

    // Clears model.
    Q_INVOKABLE void clear();

    // Marks all notifications as seen.
    Q_INVOKABLE void markAllSeen();

    // Marks single notification as seen.
    Q_INVOKABLE void markSeen(int row);

signals:
    void unseenCountChanged(int count);

private:
    QList<Notification> m_notifications;
    int m_unseenCount{ 0 };
};

}   // namespace pianolexia::notification
