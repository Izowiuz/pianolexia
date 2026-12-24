#pragma once

#include <QObject>
#include <QtQml/qqmlregistration.h>

#include "NotificationsModel.hpp"

namespace pianolexia::notification
{

// Object modeling run-persistent, user facing notifications of different types.

class NotificationCenter final : public QObject
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(NotificationCenter)
    QML_ELEMENT
    QML_UNCREATABLE("Owned by Pianolexia C++ side")
    Q_PROPERTY(NotificationsModel* notificationsModel READ notificationsModel CONSTANT)

public:
    explicit NotificationCenter(QObject* parent = nullptr);

    // Q_PROPERTY getters --->

    NotificationsModel* notificationsModel() const;

    // Q_PROPERTY getters <---

private:
    NotificationsModel* m_notificationsModel{ nullptr };
};

}   // namespace pianolexia::notification
