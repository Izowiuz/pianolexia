#pragma once

#include <QObject>
#include <QtQml/qqmlregistration.h>

namespace pianolexia::notification
{

class NotificationCenter final : public QObject
{
    Q_OBJECT
    Q_DISABLE_COPY_MOVE(NotificationCenter)

public:
    using QObject::QObject;

private:
};

}   // namespace pianolexia::notification
