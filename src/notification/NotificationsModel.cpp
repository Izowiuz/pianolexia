#include "NotificationsModel.hpp"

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
    case TextRole:
        return notification.text;
    case TypeRole:
        return QVariant::fromValue(notification.type);
    default:
        return {};
    }
}

QHash<int, QByteArray> NotificationsModel::roleNames() const
{
    return {
        { TextRole, "text" },
        { TypeRole, "type" },
    };
}

}   // namespace pianolexia::notification
