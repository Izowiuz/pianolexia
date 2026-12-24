#pragma once

#include <QDateTime>
#include <QString>
#include <QtQml/qqmlregistration.h>

namespace pianolexia::notification
{
// All the stuff concerning a single Notification.

Q_NAMESPACE
QML_NAMED_ELEMENT(Notification)

enum class Severity : quint8 { Info = 0, Warning = 1, Error = 2 };
Q_ENUM_NS(Severity)

struct Notification {
    Severity severity = Severity::Info;
    QString message;
    QDateTime timestamp = QDateTime::currentDateTimeUtc();
    bool seen{ false };
};

}   // namespace pianolexia::notification