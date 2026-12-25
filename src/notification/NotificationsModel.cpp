#include "NotificationsModel.hpp"

#include "Logging.hpp"

namespace pianolexia::notification
{

int NotificationsModel::rowCount(QModelIndex const& parent) const
{
    if (parent.isValid()) {
        return 0;
    }

    return static_cast<int>(m_notifications.size());
}

QVariant NotificationsModel::data(QModelIndex const& index, int const role) const
{
    if (!checkIndex(index, CheckIndexOption::IndexIsValid | CheckIndexOption::ParentIsInvalid)) {
        return {};
    }

    auto const& notification = m_notifications.at(index.row());

    switch (role) {
    case MessageRole:
        return notification.message;
    case SeverityRole:
        return QVariant::fromValue(notification.severity);
    case TimestampRole:
        return notification.timestamp;
    case SeenRole:
        return notification.seen;
    default:
        return {};
    }
}

QHash<int, QByteArray> NotificationsModel::roleNames() const
{
    return { { MessageRole, "message" },
             { SeverityRole, "severity" },
             { TimestampRole, "timestamp" },
             { SeenRole, "seen" } };
}

int NotificationsModel::unseenCount() const
{
    return m_unseenCount;
}

void NotificationsModel::prepend(Notification const& notification)
{
    qCInfo(lcNotification()) << "Got new notification with severity:" << notification.severity
                             << "and message:" << notification.message;

    beginInsertRows(QModelIndex(), 0, 0);

    m_notifications.prepend(notification);

    endInsertRows();

    m_unseenCount += 1;
    emit unseenCountChanged(m_unseenCount);
}

void NotificationsModel::prepend(Severity const severity, QString const& message)
{
    Notification const notification(severity, message);
    prepend(notification);
}

void NotificationsModel::clear()
{
    beginResetModel();

    m_notifications.clear();

    endResetModel();

    m_unseenCount = 0;
    emit unseenCountChanged(m_unseenCount);
}

void NotificationsModel::markAllSeen()
{
    if (m_notifications.isEmpty()) {
        return;
    }

    for (auto& notification : m_notifications) {
        notification.seen = true;
    }

    m_unseenCount = 0;

    emit unseenCountChanged(m_unseenCount);
    emit dataChanged(index(0), index(rowCount() - 1), { SeenRole });
}

void NotificationsModel::markSeen(int const row)
{
    auto const modelIndex = index(row);

    if (!checkIndex(modelIndex,
                    CheckIndexOption::IndexIsValid | CheckIndexOption::ParentIsInvalid)) {
        return;
    }

    auto& notification = m_notifications[row];

    if (notification.seen) {
        return;
    }

    notification.seen = true;

    if (m_unseenCount > 0) {
        m_unseenCount -= 1;

        emit unseenCountChanged(m_unseenCount);
    }

    emit dataChanged(modelIndex, modelIndex, { SeenRole });
}

}   // namespace pianolexia::notification
