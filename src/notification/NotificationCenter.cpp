#include "NotificationCenter.hpp"

namespace pianolexia::notification
{

NotificationCenter::NotificationCenter(QObject* parent)
    : QObject{ parent }
    , m_notificationsModel{ new NotificationsModel{ this } }
{
}

NotificationsModel* NotificationCenter::notificationsModel() const
{
    return m_notificationsModel;
}

}   // namespace pianolexia::notification