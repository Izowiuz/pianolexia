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

public:
    enum Role {
        TextRole = Qt::UserRole + 1,
        TypeRole,
    };
    Q_ENUM(Role)

    using QAbstractListModel::QAbstractListModel;

    ~NotificationsModel() override = default;

    int rowCount(QModelIndex const& parent = {}) const override;
    QVariant data(QModelIndex const& index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

private:
    QList<Notification> m_notifications;
};

}   // namespace pianolexia::notification
