#pragma once

#include <QString>

namespace pianolexia::notification
{
Q_NAMESPACE

enum class Type : std::uint8_t { Info = 0, Warning = 1, Error = 2 };
Q_ENUM_NS(Type)

struct Notification {
    Type type = Type::Info;
    QString text;
};

}   // namespace pianolexia::notification